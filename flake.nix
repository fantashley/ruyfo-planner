{
  description = "RUYFO logistics planner";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    # Not in nixpkgs. An input, so `nix flake update` updates it with no hashes
    # to edit. It follows the default branch, which upstream releases from.
    zipcodes = {
      url = "github:seanpianka/zipcodes";
      flake = false;
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      zipcodes,
      ...
    }:
    let
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-darwin"
        "x86_64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
      mkZipcodes =
        pkgs:
        pkgs.python314Packages.buildPythonPackage {
          pname = "zipcodes";
          version = (nixpkgs.lib.importTOML "${zipcodes}/Cargo.toml").workspace.package.version;
          pyproject = true;

          src = zipcodes;

          cargoDeps = pkgs.rustPlatform.importCargoLock { lockFile = "${zipcodes}/Cargo.lock"; };

          nativeBuildInputs = with pkgs.rustPlatform; [
            cargoSetupHook
            maturinBuildHook
          ];

          pythonImportsCheck = [ "zipcodes" ];
        };
      mkPythonEnv =
        pkgs:
        let
          python = pkgs.python314;
        in
        python.withPackages (
          ps: with ps; [
            fastapi
            jinja2
            ortools
            pytest
            python-multipart
            sqlmodel
            uvicorn
            (mkZipcodes pkgs)
          ]
        );
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
          pythonEnv = mkPythonEnv pkgs;
        in
        {
          default = pkgs.writeShellApplication {
            name = "ruyfo-planner";
            runtimeInputs = [ pythonEnv ];
            text = ''
              export PYTHONDONTWRITEBYTECODE=1
              export PYTHONPATH=${self}
              exec python -m uvicorn app.main:app "$@"
            '';
          };
        }
      );

      apps = forAllSystems (
        system:
        {
          default = {
            type = "app";
            program = "${self.packages.${system}.default}/bin/ruyfo-planner";
          };
        }
      );

      # The server runs nixpkgs' packages, not the PyPI ones that CI's other test
      # job installs, so `nix flake check` runs the tests against those.
      checks = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          package = self.packages.${system}.default;
          tests = pkgs.runCommand "ruyfo-planner-tests" { nativeBuildInputs = [ (mkPythonEnv pkgs) ]; } ''
            cp -r ${self} src
            chmod -R u+w src
            cd src
            python -m pytest
            touch $out
          '';
        }
      );

      nixosModules.default = import ./nixos/ruyfo-planner.nix self;

      devShells = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
          pythonEnv = mkPythonEnv pkgs;
        in
        {
          default = pkgs.mkShell {
            packages = [
              pythonEnv
              pkgs.gh
              pkgs.jujutsu
              pkgs.sqlite
            ];

            shellHook = ''
              echo "RUYFO planner dev shell"
              echo "  python -m pytest"
              echo "  python -m scripts.fixture plan example"
              echo "  python -m uvicorn app.main:app --reload"
            '';
          };
        }
      );
    };
}
