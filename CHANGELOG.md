## 1.0.2

No API changes. Takes the native fixes released since 1.0.1:

* Android: `co.pisano:feedback` **2.0.4** (was 2.0.2), which brings two native
  releases.
  * From **2.0.4**:
    * `init()` no longer sends a request while the app is in the background, for
      example when a push starts it. The request is sent, and the future
      completes, when the app comes to the foreground, so background work must
      not wait for it. This needs `androidx.startup.InitializationProvider` and
      its `ProcessLifecycleInitializer` in the merged manifest; without them the
      request is sent at once, as before.
    * `healthCheck()` no longer uses up a turn of the display rate, so it does
      not stop the next `show()` from opening the survey. It can still complete
      with `true` while `show()` completes with `displayRateLimited`.
    * Calling `clear()` before `init()` no longer turns off the display rate and
      display once until the app is restarted.
  * From **2.0.3** (bottom sheet surveys):
    * The first taps, for example on the submit button, are no longer ignored
      while the keyboard is open.
    * After the keyboard closes, a sheet that was expanded only because of it
      returns to half height and keeps the page where it was.
    * The sheet can be dragged while the keyboard is open; this closes the
      keyboard.
    * Material Components is updated from 1.4.0 to 1.12.0. An app with older
      versions is upgraded to `material` 1.12.0, `appcompat` 1.6.1, `core` 1.13.0
      and `activity` 1.8.0. Your app's `compileSdk` must be 34 or higher.
* iOS: Swift Package Manager resolves `pisano-ios` 2.0.x from **2.0.2**.
  `healthCheck()` completes with `false` when the survey was already shown and
  display once blocks it, as on Android. Before, it completed with `true`. With
  CocoaPods, change the tag in `ios/Podfile` to `2.0.2` (see the README).

## 1.0.1

No API changes. Takes the native fixes released since 1.0.0:

* Android: `co.pisano:feedback` **2.0.2** (was 2.0.0). Links that leave the
  survey open in a Custom Tab, so the user can get back to the app (2.0.1). In
  a bottom sheet survey the text field no longer stays behind the keyboard
  (2.0.2).
* iOS: Swift Package Manager resolves `pisano-ios` 2.0.x from **2.0.1**: links
  that leave the survey open in an in-app browser with a Close button. The
  podspec stays `Pisano ~> 2.0.0` because the CocoaPods Trunk is read-only and
  stops at 2.0.0; with CocoaPods, add
  `pod 'Pisano', :git => 'https://github.com/Pisano/pisano-ios.git', :tag => '2.0.1'`
  to `ios/Podfile` (see the README).

## 1.0.0

Moves the plugin onto the native Pisano 2.0 SDKs (iOS `Pisano ~> 2.0.0`,
Android `co.pisano:feedback:2.0.0`). Both report one result per `show()` and
the survey events through a separate channel; the plugin does the same.

* **BREAKING**: minimum iOS **15.0** (podspec, `Package.swift`, example app);
  Dart `>= 2.17`, Flutter `>= 3.0`.
* **BREAKING**: `FeedbackCallback` holds only `show()` results:
  `none`, `closed`, `sendFeedback`, `displayOnce`, `preventMultipleFeedback`,
  `channelQuotaExceeded`, and the new `channelPassive` and
  `displayRateLimited`. `outside` is removed (an outside tap is `closed`; the
  `closed` event's `closeReason` is `outside`), and so is `opened` (an event).
* **BREAKING**: the native plugins send the result **by name**. Android used to
  send `ordinal + 1`, so every Android result was off by one (a closed survey
  arrived as `sendFeedback`); this is fixed.
* **BREAKING**: Android `minSdk` 21, as the native `co.pisano:feedback` 2.0
  AAR requires. (The plugin itself now compiles against API 34; your app's
  `compileSdk` has no Pisano minimum.) The unused `READ_EXTERNAL_STORAGE` /
  `WRITE_EXTERNAL_STORAGE` permissions are no longer added to your app.
* **BREAKING**: `init()` completes with a `bool` (`true` when the SDK booted).
* **BREAKING**: `track()` returns `Future<bool>`: `true` when the server
  accepted the event. It used to wait on the next survey result and could
  steal a pending `show()` result on Android.
* **BREAKING**: `payload` is typed `Map<String, String>?`; `customer` is a
  `PisanoCustomer` or a `Map`. The Android plugin read `customAttrs` while the
  README documented it, so custom attributes were dropped on Android; both
  plugins now read `customAttributes`, and Dart maps `customAttrs`,
  `custom_attrs`, `phone_number`, `external_id`, `phone` (any case) onto the
  `PisanoCustomer` fields. Unknown keys are dropped with a warning.
* Results follow one rule on both platforms: a submitted survey completes
  `sendFeedback` however the widget closes afterwards; a survey that is not
  shown, or whose page cannot load, completes `none` (on iOS a `show()` without
  a successful boot used to never complete). One survey at a time: a `show()`
  while one is open or about to open completes `none`; `clear()` completes a
  pending one with `none`. Both rules are in the native SDKs; the plugins keep
  no `show()` state and complete each call from its own native result.
* Add Swift Package Manager (SPM) support for iOS, alongside CocoaPods:
  `ios/feedback_flutter_sdk/Package.swift` depends on the
  [`Pisano/pisano-ios`](https://github.com/Pisano/pisano-ios) package
  (`PisanoFeedback`, from `2.0.0`). The iOS sources moved to
  `ios/feedback_flutter_sdk/Sources/feedback_flutter_sdk/` and the plugin class
  is now `FeedbackFlutterSdkPlugin` (a deprecated `SwiftFeedbackFlutterSdkPlugin`
  typealias is kept).
* Add `events` (`Stream<PisanoEvent>`): `opened`, `feedbackSubmitted`
  (`hasChat`), `redirectedToStore` (`handledBySDK`), `closed` (`closeReason`).
* Add `setRequestTimeout(Duration)`: network timeout of every SDK request
  (default 30 seconds on both platforms).
* Add `show(dismissOnDrag:)`, `healthCheck()`, `setAutomaticStoreReview()` and
  the `PisanoCustomer` class.
* Android: `init(debugLogging:)` now turns on the native debug log too.
* Example app: event log, health check, `dismissOnDrag` and automatic store
  review switches, typed `PisanoCustomer`.

## 0.0.18

* Native pin bump for MT-38 (`disable_zoom` + keyboard/viewport) and MT-41 bottom sheet (via native SDK).
* Update iOS native SDK dependency to `~> 1.0.21`
* Update Android native SDK dependency to `co.pisano:feedback:1.3.33`
* Sync podspec version with pubspec (`0.0.18`)
* No Dart API changes — zoom controlled via Pisano channel config (`disable_zoom`)

## 0.0.17

* **BREAKING**: `code` is now a **required** parameter in `init()`. Pass the survey/channel code from the Pisano panel.
* **BREAKING**: `flowId` parameter removed from `show()`. Use optional `code` parameter instead (omit to use the boot code).
* Update iOS native SDK dependency to `~> 1.0.17`
* Update Android native SDK dependency to `co.pisano:feedback:1.3.28`
* Migrate example app Android Gradle config to declarative `plugins {}` block
* Clean up unused imports and async modifiers in Dart API

## 0.0.16

* No runtime/API changes compared to 0.0.15.
* Clean up tracked tool artifacts so `flutter pub publish` succeeds.
* Add homepage and minimum Flutter SDK constraint to `pubspec.yaml`.

## 0.0.15

* Support Dart SDK >=2.12.0 and enable Dart 3/Flutter 3 apps (upper bound <4.0.0)
* Fix Android track bridge so events reach Pisano backend reliably
* Deliver OPENED callbacks to Flutter and expose debug logging toggle
* Stop forcing Pisano iOS SDK debug mode; honor new `debugLogging` flag
* Align customer payload handling between show/track and awaitable init/clear
* Update iOS Pisano SDK dependency to `~> 1.0.16`
* Please run `pod repo update && pod install` (or `pod update Pisano`) after upgrading so the new iOS pod version is fetched; otherwise Xcode may still look for the legacy `Feedback` module.

## 0.0.14

* Fixed Android release build resource linking errors
* Added missing AndroidX dependencies (AppCompat, CardView, Material Components)
* Resolved resource conflicts for `cardview_light_background`, `windowNoTitle`, and `textAllCaps` attributes

## 0.0.13

* Updated Retrofit2 dependencies to latest stable versions
* Enhanced SDK stability and performance
* Improved error handling for network requests


## 0.0.1

* TODO: Describe initial release.
