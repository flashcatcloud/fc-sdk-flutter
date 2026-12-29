# Changelog

## 0.2.0

* Upgrade `flashcat_flutter_plugin` to 0.3.x and this package to 0.2.x
  together. Mixing the old and new plugins requires incompatible iOS SDKs.
* Use the same native FlashCat iOS SDK (0.10.0) as the Flutter plugin so both
  plugins can be installed together with Swift Package Manager or CocoaPods.

## 0.1.1

* Support `flashcat_flutter_plugin` 0.2.0.
* Upgrade the native FlashCat SDKs to Android 0.7.0 and iOS 0.6.0.
* Align the CocoaPods package version with the Dart package version.

## 0.1.0

* First FlashCat release (forked from `datadog_webview_tracking`).
* Rebrand to the FlashCat platform: package renamed to
  `flashcat_webview_tracking`; depends on `flashcat_flutter_plugin`. Native
  WebView tracking points at the FlashCat SDK forks (iOS
  `FlashcatWebViewTracking`, Android `cloud.flashcat:dd-sdk-android-webview`).

## 3.0.2

* Fix crash with iOS Webview tracking in Flutter 3.38+.

## 3.0.1

* Properly depend on Datadog 3.0.0.

## 3.0.0

* Update Kotlin version to 2.1.0.
* [Android] Fix `compileSdk` to be 35 on main package.
* Upgrade Android min versions for v3.

## 2.4.0

* Support spm in all packages. See [#776](https://github.com/DataDog/dd-sdk-flutter/issues/776)

## 2.2.0

* Fix use of webview_flutter in iOS due to API change.

## 2.1.0

* Update constraints on compatible versions of `datadog-sdk-android-webview`.

## 2.0.3

* Constrain to compatible versions of `datadog_flutter_plugin`

## 2.0.2

* Re-restrict `datadog_webview_plugin` version.

## 2.0.1

* Loosen restrictions on native SDK versions to allow `datadog_flutter_plugin` to dictate them.

## 2.0.0

* Update to v2.0 of Datadog SDKs

## 1.1.0

* Add support for Gradle 8

## 1.0.0

* Initial release
