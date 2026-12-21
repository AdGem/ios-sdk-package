# Changelog

## [4.0.1](https://github.com/AdGem/iOS-SDK/compare/4.0.0...4.0.1) (2026-12-21)


No changes since the previous release other than the version bump.

# [4.0.0](https://github.com/AdGem/iOS-SDK/compare/3.6.0...4.0.0) (2026-12-10)


### Features

* configure, show and close with one listener, and no rewards on the device ([#311](https://github.com/AdGem/iOS-SDK/issues/311)) ([82f052c](https://github.com/AdGem/iOS-SDK/commit/82f052c53ae95959008079946f6a96d5595f98cb))

### BREAKING CHANGES

* Upgrading from 3.x means code changes. Follow the migration guide, https://docs.adgem.com/docs/resources/migrations/ios-sdk-v3-migration
  - **New entry point.** `AdGem.initialize(configuration:)` and `AdGemConfiguration` are removed. Call `AdGem.configure(appId:listener:)` once at launch, `AdGem.showOfferwall(from:player:)` to show the wall over the view controller you pass, and `AdGem.close()` on logout. Wrapper SDKs use the `configure` overload that takes `frameworkName`, `frameworkVersion` and `frameworkSdkVersion`.
  - **The player goes with every show.** `AdGem.setPlayer(_:)` is removed: pass an `AdGemPlayerMetadata` to each `showOfferwall`. The new, optional `AdGem.prepare(player:)` starts the session early so the first show is faster.
  - **One listener.** `AdGem.delegate`, `AdGemDelegate`, `addEventListener(_:)` and `removeEventListener(_:)` are replaced by one `AdGemEventListener`, passed to `configure` and held strongly until `close()`. `AdGemEventKind` gains `offerwallLoaded` (with `count`) and `offerwallFailed` (with `error` and `reason`), and `offerwallClosed` now carries a `reason`.
  - **No rewards on the device.** `offerwallRewardReceived(amount:)`, `AdGemEventKind.rewardReceived` and the reward fields of `AdGemEvent` (`amount`, `campaignId`, `user`, `signature`, `rewardRef`, `source`) are removed, and the SDK no longer polls for completions. Credit players from the server postback, https://docs.adgem.com/docs/integrate/reward-mechanism/postbacks-v3
  - **No state getter.** `AdGem.state` and `AdGemState` are removed; use `AdGem.isConfigured`. A show made while the session is still loading now waits for it, for at most 5 seconds, behind the SDK's own loader.
  - **Errors.** `AdGemErrorCode.notInitialized` is now `notConfigured`, and `notReady` is now `noScreen`, with a new meaning: the view controller is not in a window, or the player has no ID. `internalError` (4) is removed.
  - `AdGem.prodBaseURL` is removed. In Objective-C, `AdGemPlayerMetadata.Builder` is now `AdGemPlayerMetadataBuilder`; the Swift name is unchanged.
  - **The wall follows the host's orientation.** It takes the orientations of the view controller that presents it; in 3.x it took them from the orientation the server sent with the session.

# [3.6.0](https://github.com/AdGem/iOS-SDK/compare/3.5.0...3.6.0) (2026-11-13)


### Features

* report the downstream SDK's framework on every telemetry event ([#282](https://github.com/AdGem/iOS-SDK/issues/282)) ([3adefbc](https://github.com/AdGem/iOS-SDK/commit/3adefbca98433ff7d3246deba94312f8cc4f72ae))

# [3.5.0](https://github.com/AdGem/iOS-SDK/compare/3.4.1...3.5.0) (2026-09-30)


### Bug Fixes

* announce the wall's native controls to VoiceOver ([#207](https://github.com/AdGem/iOS-SDK/issues/207)) ([5f94175](https://github.com/AdGem/iOS-SDK/commit/5f94175b0946380e36742ec132e75d460e296899))
* match Android on the bridge allowlist and the completion poll ([#211](https://github.com/AdGem/iOS-SDK/issues/211)) ([6331090](https://github.com/AdGem/iOS-SDK/commit/63310907232e207b2583914e5b6ca78479989b34))

## [3.4.1](https://github.com/AdGem/iOS-SDK/compare/3.4.0...3.4.1) (2026-09-14)


### Bug Fixes

* refuse camera capture when the host app declares no purpose string ([#199](https://github.com/AdGem/iOS-SDK/issues/199)) ([26adb43](https://github.com/AdGem/iOS-SDK/commit/26adb433b8893a41bc6052d0399a953351b25ef4))

# [3.4.0](https://github.com/AdGem/iOS-SDK/compare/3.3.1...3.4.0) (2026-09-11)


### Features

* **api:** add AdGemEventListener for session, wall and reward detail ([#198](https://github.com/AdGem/iOS-SDK/issues/198)) ([fa42333](https://github.com/AdGem/iOS-SDK/commit/fa42333b634f4468973ba411caa70bc6b0eb00dd))

## [3.3.1](https://github.com/AdGem/iOS-SDK/compare/3.3.0...3.3.1) (2026-09-11)


### Bug Fixes

* register the App Store click even when the payload is unusable ([#197](https://github.com/AdGem/iOS-SDK/issues/197)) ([ef47076](https://github.com/AdGem/iOS-SDK/commit/ef47076a3b3a09d5f6c8463805d886ebea31ba0d))

# [3.3.0](https://github.com/AdGem/iOS-SDK/compare/3.2.3...3.3.0) (2026-09-10)


### Features

* **api:** document and guard the [@objc](https://github.com/objc) boundary, add createdAt(String) ([#195](https://github.com/AdGem/iOS-SDK/issues/195)) ([21f9e79](https://github.com/AdGem/iOS-SDK/commit/21f9e7985986a074f92ef7fe2deeb92d7a6ce2eb)), closes [AdGem/Android-SDK#417](https://github.com/AdGem/Android-SDK/issues/417) [AdGem/Android-SDK#417](https://github.com/AdGem/Android-SDK/issues/417)

## [3.2.3](https://github.com/AdGem/iOS-SDK/compare/3.2.2...3.2.3) (2026-09-09)


### Bug Fixes

* refill the closed-wall poll budget and synchronise the replay guard ([#194](https://github.com/AdGem/iOS-SDK/issues/194)) ([b6a36bf](https://github.com/AdGem/iOS-SDK/commit/b6a36bf819aef1da494f204b77a03ce0d748f2c7)), closes [#410](https://github.com/AdGem/iOS-SDK/issues/410)

## [3.2.2](https://github.com/AdGem/iOS-SDK/compare/3.2.1...3.2.2) (2026-09-08)


### Bug Fixes

* keep the offer wall's close button on server-driven error routes ([#193](https://github.com/AdGem/iOS-SDK/issues/193)) ([08eb822](https://github.com/AdGem/iOS-SDK/commit/08eb8225b4486228f99928cda199265906bd5644))

## [3.2.1](https://github.com/AdGem/iOS-SDK/compare/3.2.0...3.2.1) (2026-09-08)


### Bug Fixes

* correct what the iOS SDK sends and what it reads back from /session ([#192](https://github.com/AdGem/iOS-SDK/issues/192)) ([d781649](https://github.com/AdGem/iOS-SDK/commit/d781649d3bb078ecac99f8f910b40a1873157e45))

# [3.2.0](https://github.com/AdGem/iOS-SDK/compare/3.1.0...3.2.0) (2026-09-03)


### Features

* obey the telemetry sample rate the backend sends ([#190](https://github.com/AdGem/iOS-SDK/issues/190)) ([f4dd7d3](https://github.com/AdGem/iOS-SDK/commit/f4dd7d3e7d4797d1e1b9ff526e47157661f72c93))

# [3.1.0](https://github.com/AdGem/iOS-SDK/compare/3.0.0...3.1.0) (2026-08-31)


### Features

* emit telemetry for every observable SDK event ([#186](https://github.com/AdGem/iOS-SDK/issues/186)) ([af57203](https://github.com/AdGem/iOS-SDK/commit/af5720399dd44f83614ce51823339e1ecdc6a143))

# [3.0.0](https://github.com/AdGem/iOS-SDK/compare/2.4.1...3.0.0) (2026-07-28)


* feat!: release 3.0.0 (#177) ([8a1b07e](https://github.com/AdGem/iOS-SDK/commit/8a1b07e6da3a460aaba2588892b784c4066f8a05)), closes [#177](https://github.com/AdGem/iOS-SDK/issues/177) [#165](https://github.com/AdGem/iOS-SDK/issues/165) [#175](https://github.com/AdGem/iOS-SDK/issues/175) [#176](https://github.com/AdGem/iOS-SDK/issues/176) [#174](https://github.com/AdGem/iOS-SDK/issues/174) [#168](https://github.com/AdGem/iOS-SDK/issues/168) [#174](https://github.com/AdGem/iOS-SDK/issues/174)


### BREAKING CHANGES

* setPlayerMetaData(metaData:) is replaced by
initialize(configuration:) + setPlayer(_:); AdGemAppID is removed.

# [3.0.0-beta.6](https://github.com/AdGem/iOS-SDK/compare/3.0.0-beta.5...3.0.0-beta.6) (2026-07-09)


### Bug Fixes

* limit player ID to 256 characters ([#176](https://github.com/AdGem/iOS-SDK/issues/176)) ([056fefc](https://github.com/AdGem/iOS-SDK/commit/056fefc39c2b24472b8f7a89aa0e7b61e9280b7b))

# [3.0.0-beta.5](https://github.com/AdGem/iOS-SDK/compare/3.0.0-beta.4...3.0.0-beta.5) (2026-07-09)


### Bug Fixes

* outdated player metadata builder init in readme ([39c2144](https://github.com/AdGem/iOS-SDK/commit/39c21447d7c49aa3c9264d10e744e6ff5001a49e))

# [3.0.0-beta.4](https://github.com/AdGem/iOS-SDK/compare/3.0.0-beta.3...3.0.0-beta.4) (2026-07-02)


### Bug Fixes

* **idfa:** gate IDFA on ATTrackingManager authorization ([#168](https://github.com/AdGem/iOS-SDK/issues/168)) ([3b767ba](https://github.com/AdGem/iOS-SDK/commit/3b767ba1397b8b64b11a0ba4dcacdd9d1a19a303)), closes [#158](https://github.com/AdGem/iOS-SDK/issues/158)

# [3.0.0-beta.3](https://github.com/AdGem/iOS-SDK/compare/3.0.0-beta.2...3.0.0-beta.3) (2026-07-02)


### Bug Fixes

* **networking:** remove dead carrier_name collection ([#169](https://github.com/AdGem/iOS-SDK/issues/169)) ([1548073](https://github.com/AdGem/iOS-SDK/commit/154807365289daca2fb87d62eb5f6f1cacc8e37b)), closes [#160](https://github.com/AdGem/iOS-SDK/issues/160)

# [3.0.0-beta.2](https://github.com/AdGem/iOS-SDK/compare/3.0.0-beta.1...3.0.0-beta.2) (2026-07-02)


### Bug Fixes

* **offerwall:** present from topmost view controller ([#170](https://github.com/AdGem/iOS-SDK/issues/170)) ([3204551](https://github.com/AdGem/iOS-SDK/commit/3204551eca945cc13d0bf0ab24b5c68c56981a58)), closes [#159](https://github.com/AdGem/iOS-SDK/issues/159)

# [3.0.0-beta.1](https://github.com/AdGem/iOS-SDK/compare/2.4.1...3.0.0-beta.1) (2026-06-24)


* feat!: redesign iOS SDK initialization flow and lifecycle (#165) ([c6f5df1](https://github.com/AdGem/iOS-SDK/commit/c6f5df18e4699344090f49196ec094aebc4d4107)), closes [#165](https://github.com/AdGem/iOS-SDK/issues/165) [#140](https://github.com/AdGem/iOS-SDK/issues/140) [#164](https://github.com/AdGem/iOS-SDK/issues/164)


### BREAKING CHANGES

* setPlayerMetaData(metaData:) is replaced by
initialize(configuration:) + setPlayer(_:); AdGemAppID is removed.

* fix(networking): align session/completion flag types with the wire format

`should_poll` arrives as a numeric flag (0/1) while `completed` arrives as
a JSON boolean. The strict decodes (Bool for should_poll, then Int for
completed) each threw a typeMismatch and aborted response handling. Model
`shouldPoll` as `Int?` and keep `completed` as `Bool?` to match what the
backend actually sends, and interpret should_poll non-zero as true. Add
decoding tests covering both shapes.

* refactor(core): drop main-thread-only device params; init is thread-safe

Remove display_w/display_h, display_orientation, and device_name from the
device query items. These were the only parameters requiring main-thread UIKit
reads (UIScreen, UIDevice.name/.orientation), which forced a DispatchQueue.main
.sync during core init and a latent deadlock risk. They are also low value:
screen size is derivable from the device model, orientation was captured once
and went stale, and device_name is generic on modern iOS.

The remaining device fields are all thread-safe, so AdGemCore.init now builds
its query items inline with no main-thread hop and is safe to call from any
thread. Removes the onMainSync and orientation helpers.

## [2.4.1](https://github.com/AdGem/iOS-SDK/compare/2.4.0...2.4.1) (2026-06-09)


### Bug Fixes

* **ci:** include single-# changelog headings in SPM release notes ([#163](https://github.com/AdGem/iOS-SDK/issues/163)) ([d0eae0c](https://github.com/AdGem/iOS-SDK/commit/d0eae0c5804e050c4f443e277948756d87ee1941))

# [2.4.0](https://github.com/AdGem/iOS-SDK/compare/2.3.3...2.4.0) (2026-06-01)


### Bug Fixes

* **ci:** fix certificate refresh lane (api key + nuke + regen) ([#155](https://github.com/AdGem/iOS-SDK/issues/155)) ([050bffc](https://github.com/AdGem/iOS-SDK/commit/050bffcdc7f4055275df0cc8fc497a6bd393d408))


### Features

* **ci:** migrate to SPM distribution ([#148](https://github.com/AdGem/iOS-SDK/issues/148)) ([61900df](https://github.com/AdGem/iOS-SDK/commit/61900df25c0e5a43e502e2ba8c93b16cf23cfc69))

## [2.3.3](https://github.com/AdGem/iOS-SDK/compare/2.3.2...2.3.3) (2026-05-15)


### Bug Fixes

* close button image not loading in pre-built framework ([#149](https://github.com/AdGem/iOS-SDK/issues/149)) ([270be10](https://github.com/AdGem/iOS-SDK/commit/270be10bfe68855f59068c0e451a461a0cfcd037))

## [2.3.2](https://github.com/AdGem/iOS-SDK/compare/2.3.1...2.3.2) (2026-05-12)


### Bug Fixes

* **unused-code:** Remove unused getEnvironments method from AdGemManager ([#145](https://github.com/AdGem/iOS-SDK/issues/145)) ([107c25c](https://github.com/AdGem/iOS-SDK/commit/107c25c79e32c9aea07b4d474bc8464b72e4f20f))

## [2.3.1](https://github.com/AdGem/iOS-SDK/compare/2.3.0...2.3.1) (2026-04-30)


### Bug Fixes

* **ci:** use macos-26 runner for TestFlight upload ([#142](https://github.com/AdGem/iOS-SDK/issues/142)) ([20a00fe](https://github.com/AdGem/iOS-SDK/commit/20a00fe39e686247acd28f7a780c865e053b3af5))

# [2.3.0](https://github.com/AdGem/iOS-SDK/compare/2.2.0...2.3.0) (2026-04-29)


### Bug Fixes

* **offerwall:** prevent crash when offerwall is opened before player metadata is set ([#141](https://github.com/AdGem/iOS-SDK/issues/141)) ([e926134](https://github.com/AdGem/iOS-SDK/commit/e9261346d78e4f15ba28f0a1756360211f0d2728))


### Features

* present offerwall in fullscreen mode ([#138](https://github.com/AdGem/iOS-SDK/issues/138)) ([f3172a1](https://github.com/AdGem/iOS-SDK/commit/f3172a171e653dfe466ab42eceae2fa84d5429d1))

# [2.2.0](https://github.com/AdGem/iOS-SDK/compare/2.1.2...2.2.0) (2026-04-14)


### Features

* **ci:** add DORA deployment metrics ([#139](https://github.com/AdGem/iOS-SDK/issues/139)) ([5bcb260](https://github.com/AdGem/iOS-SDK/commit/5bcb260fe0178829d538324bd52cb9739dbaad04))

## [2.1.2](https://github.com/AdGem/iOS-SDK/compare/2.1.1...2.1.2) (2025-11-18)


### Bug Fixes

* **ci:** remove debug steps ([#124](https://github.com/AdGem/iOS-SDK/issues/124)) ([4a75246](https://github.com/AdGem/iOS-SDK/commit/4a75246c0967de4960749d53f9ecda704f53253f))

## [2.1.1](https://github.com/AdGem/iOS-SDK/compare/2.1.0...2.1.1) (2025-09-29)


### Bug Fixes

* **ci:** iOS 18 SDK compatible pipeline ([#117](https://github.com/AdGem/iOS-SDK/issues/117)) ([c7941da](https://github.com/AdGem/iOS-SDK/commit/c7941dafecdfa14d4935d87ed39f8fe707ed2a1b))

# [2.1.0](https://github.com/AdGem/iOS-SDK/compare/2.0.0...2.1.0) (2025-09-29)


### Features

* Align device info query param names with API specs ([#116](https://github.com/AdGem/iOS-SDK/issues/116)) ([e65fdf0](https://github.com/AdGem/iOS-SDK/commit/e65fdf0bf31f4dd3427d428168955e20de09d8c9))

# [2.0.0](https://github.com/AdGem/iOS-SDK/compare/1.9.3...2.0.0) (2024-09-06)


### Bug Fixes

* completed offers not displayed ([#103](https://github.com/AdGem/iOS-SDK/issues/103)) ([a5823e4](https://github.com/AdGem/iOS-SDK/commit/a5823e4a54c4d181a5ede38cc6e95e6b3289257b))
* get completed offers status ([#102](https://github.com/AdGem/iOS-SDK/issues/102)) ([5846f25](https://github.com/AdGem/iOS-SDK/commit/5846f252aca25429b655ec4df79bad52b7409a40))
* missing `NSCameraUsageDescription` in Info.plist causes the app to crash ([#101](https://github.com/AdGem/iOS-SDK/issues/101)) ([4490fab](https://github.com/AdGem/iOS-SDK/commit/4490fabaf4542d89e2c45770aa0e55b8f4f9ff62))
* web view behavior ([#104](https://github.com/AdGem/iOS-SDK/issues/104)) ([3c602b6](https://github.com/AdGem/iOS-SDK/commit/3c602b61efbc584b06cc56322ce54d212ed82f9b))


### Features

* update README.md ([#99](https://github.com/AdGem/iOS-SDK/issues/99)) ([9f529eb](https://github.com/AdGem/iOS-SDK/commit/9f529ebc040c0bac8f92795358bd5e58e0433ce6))


### BREAKING CHANGES

* Notice about breaking changes was added.

# [2.0.0-beta.5](https://github.com/AdGem/iOS-SDK/compare/2.0.0-beta.4...2.0.0-beta.5) (2024-08-15)


### Bug Fixes

* web view behavior ([#104](https://github.com/AdGem/iOS-SDK/issues/104)) ([3c602b6](https://github.com/AdGem/iOS-SDK/commit/3c602b61efbc584b06cc56322ce54d212ed82f9b))

# [2.0.0-beta.4](https://github.com/AdGem/iOS-SDK/compare/2.0.0-beta.3...2.0.0-beta.4) (2024-08-12)


### Bug Fixes

* completed offers not displayed ([#103](https://github.com/AdGem/iOS-SDK/issues/103)) ([a5823e4](https://github.com/AdGem/iOS-SDK/commit/a5823e4a54c4d181a5ede38cc6e95e6b3289257b))

# [2.0.0-beta.3](https://github.com/AdGem/iOS-SDK/compare/2.0.0-beta.2...2.0.0-beta.3) (2024-08-07)


### Bug Fixes

* missing `NSCameraUsageDescription` in Info.plist causes the app to crash ([#101](https://github.com/AdGem/iOS-SDK/issues/101)) ([4490fab](https://github.com/AdGem/iOS-SDK/commit/4490fabaf4542d89e2c45770aa0e55b8f4f9ff62))

# [2.0.0-beta.2](https://github.com/AdGem/iOS-SDK/compare/2.0.0-beta.1...2.0.0-beta.2) (2024-08-06)


### Bug Fixes

* get completed offers status ([#102](https://github.com/AdGem/iOS-SDK/issues/102)) ([5846f25](https://github.com/AdGem/iOS-SDK/commit/5846f252aca25429b655ec4df79bad52b7409a40))

# [2.0.0-beta.1](https://github.com/AdGem/iOS-SDK/compare/1.9.3...2.0.0-beta.1) (2024-07-29)


### Features

* update README.md ([#99](https://github.com/AdGem/iOS-SDK/issues/99)) ([9f529eb](https://github.com/AdGem/iOS-SDK/commit/9f529ebc040c0bac8f92795358bd5e58e0433ce6))


### BREAKING CHANGES

* Notice about breaking changes was added.

## [1.9.3](https://github.com/AdGem/iOS-SDK/compare/1.9.2...1.9.3) (2024-07-08)


### Bug Fixes

* tesflight upload ([#93](https://github.com/AdGem/iOS-SDK/issues/93)) ([1141382](https://github.com/AdGem/iOS-SDK/commit/11413827858d83955aabbcf518fafd91ead338fa))

## [1.9.2](https://github.com/AdGem/iOS-SDK/compare/1.9.1...1.9.2) (2024-07-08)


### Bug Fixes

* remove deprecated api usages and fix warnings ([#89](https://github.com/AdGem/iOS-SDK/issues/89)) ([e10bdfb](https://github.com/AdGem/iOS-SDK/commit/e10bdfbdeb28ad6e34eca7884f61f4c87eca6545))

## [1.9.1](https://github.com/AdGem/iOS-SDK/compare/1.9.0...1.9.1) (2024-06-27)


### Bug Fixes

* adds manual approval to publish to cocoapods ([#91](https://github.com/AdGem/iOS-SDK/issues/91)) ([154bd44](https://github.com/AdGem/iOS-SDK/commit/154bd445003af2f28333a3f274cdb5df3a6ebae4))

# [1.9.0](https://github.com/AdGem/iOS-SDK/compare/1.8.0...1.9.0) (2024-06-25)


### Features

* security improvements ([#88](https://github.com/AdGem/iOS-SDK/issues/88)) ([5b339c6](https://github.com/AdGem/iOS-SDK/commit/5b339c642b27f2834233ac05215bb39981ae600c))

# [1.8.0](https://github.com/AdGem/iOS-SDK/compare/1.7.11...1.8.0) (2024-04-16)


### Features

* integrate automatic pr linting with github actions ([#78](https://github.com/AdGem/iOS-SDK/issues/78)) ([9dd0795](https://github.com/AdGem/iOS-SDK/commit/9dd07950165a51a51ee36a75917963c23408eb18))

## [1.7.11](https://github.com/AdGem/iOS-SDK/compare/1.7.10...1.7.11) (2024-04-15)


### Bug Fixes

* updates runner macos version ([#76](https://github.com/AdGem/iOS-SDK/issues/76)) ([ae2877e](https://github.com/AdGem/iOS-SDK/commit/ae2877e0d172a1afe08722060c7a50e9a29f669f))

## [1.7.10](https://github.com/AdGem/iOS-SDK/compare/1.7.9...1.7.10) (2024-04-15)


### Bug Fixes

* updates runner macos version ([#75](https://github.com/AdGem/iOS-SDK/issues/75)) ([9fc7f58](https://github.com/AdGem/iOS-SDK/commit/9fc7f58d1a00b9473f2d431f73dcbc4a7ac12be5))

## [1.7.9](https://github.com/AdGem/iOS-SDK/compare/1.7.8...1.7.9) (2024-04-15)


### Bug Fixes

* deletes circleci config ([#74](https://github.com/AdGem/iOS-SDK/issues/74)) ([385f84d](https://github.com/AdGem/iOS-SDK/commit/385f84d7a3ecca487574c419b7b27ffe6b98e8f6))

## [1.7.8](https://github.com/AdGem/iOS-SDK/compare/1.7.7...1.7.8) (2024-04-15)


### Bug Fixes

* deploy to cocoapods ([#72](https://github.com/AdGem/iOS-SDK/issues/72)) ([24f3ea5](https://github.com/AdGem/iOS-SDK/commit/24f3ea59e98cfd7b87370165feb5b6fd1f780cd2))

## [1.7.7](https://github.com/AdGem/iOS-SDK/compare/1.7.6...1.7.7) (2024-04-15)


### Bug Fixes

* cocoapods deploy ([#71](https://github.com/AdGem/iOS-SDK/issues/71)) ([c012b71](https://github.com/AdGem/iOS-SDK/commit/c012b7121cdc71bd1407f0cfe47430e8cbee6832))

## [1.7.6](https://github.com/AdGem/iOS-SDK/compare/1.7.5...1.7.6) (2024-04-12)


### Bug Fixes

* zip problem for s3 ([#69](https://github.com/AdGem/iOS-SDK/issues/69)) ([3329980](https://github.com/AdGem/iOS-SDK/commit/332998090926c08a8005a8e965ef9c7d1b216024))

## [1.7.5](https://github.com/AdGem/iOS-SDK/compare/1.7.4...1.7.5) (2024-04-12)


### Bug Fixes

* debugs the folder structure ([#68](https://github.com/AdGem/iOS-SDK/issues/68)) ([0223e86](https://github.com/AdGem/iOS-SDK/commit/0223e8662925b345f4f79d1f3125357bbd70a286))

## [1.7.4](https://github.com/AdGem/iOS-SDK/compare/1.7.3...1.7.4) (2024-04-12)


### Bug Fixes

* creates AdGemSdk.xcframework ([#67](https://github.com/AdGem/iOS-SDK/issues/67)) ([0561c54](https://github.com/AdGem/iOS-SDK/commit/0561c5453b82b60c65d8c2df56612714aa0b0915))

## [1.7.3](https://github.com/AdGem/iOS-SDK/compare/1.7.2...1.7.3) (2024-04-12)


### Bug Fixes

* AdGemSdk.xcframework folder structure ([#66](https://github.com/AdGem/iOS-SDK/issues/66)) ([fc873b1](https://github.com/AdGem/iOS-SDK/commit/fc873b1d29de9ac094d7693ab537fca3ad58dff5))

## [1.7.2](https://github.com/AdGem/iOS-SDK/compare/1.7.1...1.7.2) (2024-04-12)


### Bug Fixes

* updates execution order ([#65](https://github.com/AdGem/iOS-SDK/issues/65)) ([2491852](https://github.com/AdGem/iOS-SDK/commit/24918529a1da8211f9c5963d84b8f085e6d77396))

## [1.7.1](https://github.com/AdGem/iOS-SDK/compare/1.7.0...1.7.1) (2024-04-12)


### Bug Fixes

* updates aws credentials version ([#64](https://github.com/AdGem/iOS-SDK/issues/64)) ([8661442](https://github.com/AdGem/iOS-SDK/commit/866144246b66850bfc5af130572ff90d899f2c3d))

# [1.7.0](https://github.com/AdGem/iOS-SDK/compare/1.6.2...1.7.0) (2024-04-11)


### Features

* push to cocoadpods ([#63](https://github.com/AdGem/iOS-SDK/issues/63)) ([7a46670](https://github.com/AdGem/iOS-SDK/commit/7a46670d205d57aff937c1aad68f080f93625be2))

## [1.6.2](https://github.com/AdGem/iOS-SDK/compare/1.6.1...1.6.2) (2024-04-11)


### Bug Fixes

*  post release workflow ([#62](https://github.com/AdGem/iOS-SDK/issues/62)) ([af4732a](https://github.com/AdGem/iOS-SDK/commit/af4732adcb3ab20319717d1b9ebd08378c2024d9))

## [1.6.1](https://github.com/AdGem/iOS-SDK/compare/1.6.0...1.6.1) (2024-04-09)


### Bug Fixes

* release lane s3 fix ([#60](https://github.com/AdGem/iOS-SDK/issues/60)) ([739cc44](https://github.com/AdGem/iOS-SDK/commit/739cc4470c30a1cbf9693111ddb35f88ffd094fd))

# [1.6.0](https://github.com/AdGem/iOS-SDK/compare/1.5.4...1.6.0) (2024-04-09)


### Bug Fixes

* adds rubys bundler to the pipeline ([#48](https://github.com/AdGem/iOS-SDK/issues/48)) ([f2b29d0](https://github.com/AdGem/iOS-SDK/commit/f2b29d0aefeb473c226bb97e656edb12d14495cb))
* changes ruby version to 3.1 ([#49](https://github.com/AdGem/iOS-SDK/issues/49)) ([626ec13](https://github.com/AdGem/iOS-SDK/commit/626ec1361c5166cd9db9658278e987686f2863cb))
* debugs path files ([#57](https://github.com/AdGem/iOS-SDK/issues/57)) ([7b8f011](https://github.com/AdGem/iOS-SDK/commit/7b8f011c589b0e8b9420c57b8358c0ae3be2b161))
* deletes space ([#53](https://github.com/AdGem/iOS-SDK/issues/53)) ([766523b](https://github.com/AdGem/iOS-SDK/commit/766523bf876f538b67f5c0c98603e7e75b6458f3))
* fix path and releaserc ([#52](https://github.com/AdGem/iOS-SDK/issues/52)) ([e5fbbfb](https://github.com/AdGem/iOS-SDK/commit/e5fbbfb33c7ef31f3c776852ff27845ddeadadff))
* release update lane for semantic release ([#59](https://github.com/AdGem/iOS-SDK/issues/59)) ([5860735](https://github.com/AdGem/iOS-SDK/commit/586073517498cedc1d8a0ec83d72a02d8ea7bdee))
* sed refactor ([#55](https://github.com/AdGem/iOS-SDK/issues/55)) ([df84758](https://github.com/AdGem/iOS-SDK/commit/df8475892487ce7aa4bcd3cd930b11c78feadbec))
* semantic release ([#47](https://github.com/AdGem/iOS-SDK/issues/47)) ([1e3e1b0](https://github.com/AdGem/iOS-SDK/commit/1e3e1b06913d71f3ab4b2244de9343f8ba08f104))
* typo iOS path ([#51](https://github.com/AdGem/iOS-SDK/issues/51)) ([2fa15dc](https://github.com/AdGem/iOS-SDK/commit/2fa15dc859db7d8b998758ac5a17ea056ed64e2a))
* updates fastfile to update podspec ([#50](https://github.com/AdGem/iOS-SDK/issues/50)) ([a579dba](https://github.com/AdGem/iOS-SDK/commit/a579dba5b4da8554bd6403ccdb769c089cb1294c))
* updates path ([#58](https://github.com/AdGem/iOS-SDK/issues/58)) ([bc2c2dd](https://github.com/AdGem/iOS-SDK/commit/bc2c2dd3303dbcad7388a46316aeba415a80b564))


### Features

* build using faslane ([#45](https://github.com/AdGem/iOS-SDK/issues/45)) ([e9137a3](https://github.com/AdGem/iOS-SDK/commit/e9137a33a8beba84539602107163060693740ff3))
* fastlane execution from githubactions ([#44](https://github.com/AdGem/iOS-SDK/issues/44)) ([2aa2495](https://github.com/AdGem/iOS-SDK/commit/2aa249540f7fdb652e671d9f469d6befa5e3e475))

## [1.5.4](https://github.com/AdGem/iOS-SDK/compare/1.5.3...1.5.4) (2024-03-18)


### Bug Fixes

* add bot github token to checkout ([#32](https://github.com/AdGem/iOS-SDK/issues/32)) ([46eea98](https://github.com/AdGem/iOS-SDK/commit/46eea9812870506faa9060c8bc73ff875da0be97))
* add release rc file for configuring semantic release ([d469932](https://github.com/AdGem/iOS-SDK/commit/d4699328b6250e123324e54cdb07efaa2b076bf3))
