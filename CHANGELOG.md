# Changelog

## [0.6.6](https://github.com/fantashley/ruyfo-planner/compare/v0.6.5...v0.6.6) (2026-12-31)


### Bug Fixes

* **deps:** update flake.lock inputs ([#49](https://github.com/fantashley/ruyfo-planner/issues/49)) ([758f8ca](https://github.com/fantashley/ruyfo-planner/commit/758f8ca95006706a265223caeb5c7d3dde2de864))


### Documentation

* **ci:** say what the Python matrix is for ([#51](https://github.com/fantashley/ruyfo-planner/issues/51)) ([230531c](https://github.com/fantashley/ruyfo-planner/commit/230531c817b7819007a2849f4db2c3ef726daa75))

## [0.6.5](https://github.com/fantashley/ruyfo-planner/compare/v0.6.4...v0.6.5) (2026-12-25)


### Bug Fixes

* **deps:** update zipcodes to 3.0.1 ([#45](https://github.com/fantashley/ruyfo-planner/issues/45)) ([edd687a](https://github.com/fantashley/ruyfo-planner/commit/edd687afec4dcc098b83115e3a09ed9ad1ab07fd))

## [0.6.4](https://github.com/fantashley/ruyfo-planner/compare/v0.6.3...v0.6.4) (2026-10-24)


### Bug Fixes

* **deps:** nix flake update, drop obsolete or-tools overlay, add Dependabot ([#35](https://github.com/fantashley/ruyfo-planner/issues/35)) ([b6fc249](https://github.com/fantashley/ruyfo-planner/commit/b6fc24992adf8e246f64dab5f21129db9f4cb1cd))

## [0.6.3](https://github.com/fantashley/ruyfo-planner/compare/v0.6.2...v0.6.3) (2026-07-12)


### Bug Fixes

* **build:** only override or-tools when the build would actually fail ([#33](https://github.com/fantashley/ruyfo-planner/issues/33)) ([20f580e](https://github.com/fantashley/ruyfo-planner/commit/20f580e2eec245f9dfcf28265a37718b0db4e13d))

## [0.6.2](https://github.com/fantashley/ruyfo-planner/compare/v0.6.1...v0.6.2) (2026-07-12)


### Bug Fixes

* **build:** trip-wire to flag the or-tools overlay when it becomes obsolete ([#31](https://github.com/fantashley/ruyfo-planner/issues/31)) ([136943f](https://github.com/fantashley/ruyfo-planner/commit/136943fadeb86928d255bbfab1ec6c6d1f37a16e))

## [0.6.1](https://github.com/fantashley/ruyfo-planner/compare/v0.6.0...v0.6.1) (2026-07-11)


### Bug Fixes

* **build:** skip or-tools pkg_resources ctest so it builds on current nixpkgs ([#29](https://github.com/fantashley/ruyfo-planner/issues/29)) ([3227a90](https://github.com/fantashley/ruyfo-planner/commit/3227a90b2ca3a69eb633c8dc236431d5f6424139))

## [0.6.0](https://github.com/fantashley/ruyfo-planner/compare/v0.5.0...v0.6.0) (2026-06-23)


### Features

* **alerts:** operator email alerts on event create + email confirm ([#27](https://github.com/fantashley/ruyfo-planner/issues/27)) ([154081b](https://github.com/fantashley/ruyfo-planner/commit/154081bacfcc9a137a591abf6da721e7715903e2))

## [0.5.0](https://github.com/fantashley/ruyfo-planner/compare/v0.4.0...v0.5.0) (2026-06-23)


### Features

* **security:** drop reCAPTCHA from the /recover form ([#25](https://github.com/fantashley/ruyfo-planner/issues/25)) ([9939ef6](https://github.com/fantashley/ruyfo-planner/commit/9939ef6e2db62f96a82d98d4516654ec7a3177e8))

## [0.4.0](https://github.com/fantashley/ruyfo-planner/compare/v0.3.0...v0.4.0) (2026-06-23)


### Features

* **security:** add reCAPTCHA to the event and recovery forms ([#21](https://github.com/fantashley/ruyfo-planner/issues/21)) ([dc2ddda](https://github.com/fantashley/ruyfo-planner/commit/dc2ddda80f575503bf6d2388eae7ede345bfb683))
* **security:** verified, opt-in email recovery (no mail on create) ([#24](https://github.com/fantashley/ruyfo-planner/issues/24)) ([2454b57](https://github.com/fantashley/ruyfo-planner/commit/2454b576f1f6ea01ab4ff7d3abd3fd9a5311be59))

## [0.3.0](https://github.com/fantashley/ruyfo-planner/compare/v0.2.0...v0.3.0) (2026-06-22)


### Features

* **event:** record creation timestamp ([#19](https://github.com/fantashley/ruyfo-planner/issues/19)) ([49a7c27](https://github.com/fantashley/ruyfo-planner/commit/49a7c27321a6fba4c46c7e6071dfdcffe29322b8))
* **security:** defend the email forms against bot abuse ([#20](https://github.com/fantashley/ruyfo-planner/issues/20)) ([b6830bc](https://github.com/fantashley/ruyfo-planner/commit/b6830bc5e0c22d5dd77af40b9ea1fa9cb1a1ec92))
* simpler riding input and recent-events cleanup ([#18](https://github.com/fantashley/ruyfo-planner/issues/18)) ([a7ddea6](https://github.com/fantashley/ruyfo-planner/commit/a7ddea65afb2a4858613b4186b5bdb47cf8f15d6))


### Bug Fixes

* **export:** omit return preferences for non-SAG supporters ([#17](https://github.com/fantashley/ruyfo-planner/issues/17)) ([2bb116e](https://github.com/fantashley/ruyfo-planner/commit/2bb116eb61b1ecdb1dfc787caab9002878ce4e98))


### Documentation

* refresh README for organizer links, email recovery, and new modules ([#12](https://github.com/fantashley/ruyfo-planner/issues/12)) ([5093ff6](https://github.com/fantashley/ruyfo-planner/commit/5093ff68a31e1d9582e83e2a1c7b575c32cbc32f))

## [0.2.0](https://github.com/fantashley/ruyfo-planner/compare/v0.1.0...v0.2.0) (2026-06-15)


### Features

* show the app version in the page footer ([606155c](https://github.com/fantashley/ruyfo-planner/commit/606155c908a94298265acc9172934d5bf6094846))
* show the app version in the page footer ([30e4dfa](https://github.com/fantashley/ruyfo-planner/commit/30e4dfa636af2efa868477c6950a33175909aaa2))
