# Included by the device trees when WITH_GMS=true (microG builds).
# CromiteWebView overrides the stock webview; it only exists once update.sh has fetched the APK.
ifneq ($(wildcard vendor/cromite/prebuilt/arm64/SystemWebView.apk),)
PRODUCT_PACKAGES += \
    CromiteWebView
endif
