# android_vendor_cromite

[Cromite](https://github.com/uazo/cromite)'s SystemWebView for LineageOS 17.1 / RR-Q microG builds.
It replaces the stock `webview` (same package, `com.android.webview`, minimum SDK 29) and keeps
Cromite's signature. It ships 64-bit and 32-bit ARM libraries.

* `. build/envsetup.sh` runs `vendorsetup.sh`, which downloads the pinned release (checked by
  SHA-256) into `prebuilt/arm64/` when it is missing or doesn't match, as
  [lineageos4microg's vendor/partner_gms](https://github.com/lineageos4microg/android_vendor_partner_gms)
  does for the microG APKs. `./update.sh` forces a fresh download. The APK is not committed: it
  is ~300 MB, over GitHub's file limit.
* The device product makefiles always inherit `config.mk`. `Android.mk` uses Cromite (replacing
  the stock webview) only when `WITH_GMS=true` (RR-Q: `GAPPS=false`, which sets it); otherwise, or without the APK, `CromiteWebView`
  is an empty placeholder and the stock webview stays.
