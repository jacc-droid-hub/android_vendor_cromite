# android_vendor_cromite

[Cromite](https://github.com/uazo/cromite)'s SystemWebView for LineageOS 17.1 / RR-Q microG builds.
It replaces the stock `webview` (same package, `com.android.webview`, minimum SDK 29) and keeps
Cromite's signature. It ships 64-bit and 32-bit ARM libraries.

* `./update.sh` downloads the pinned release (checked by SHA-256) into `prebuilt/arm64/`.
  The APK is not committed: it is ~300 MB, over GitHub's file limit.
* The device trees inherit `config.mk` when `WITH_GMS=true`. Without the APK the build warns and
  keeps the stock webview.
