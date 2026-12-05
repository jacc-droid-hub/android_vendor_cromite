# Cromite SystemWebView (https://github.com/uazo/cromite), replacing the stock webview.
# The APK is not in git (GitHub's 100 MB file limit): run ./update.sh to download it.

LOCAL_PATH := $(call my-dir)

CROMITE_WEBVIEW_APK := $(LOCAL_PATH)/prebuilt/arm64/SystemWebView.apk

# Decided here rather than in the product makefiles: Android.mk files are read after all of the
# product config, so WITH_GMS set by the vendor config (RR's FOSS builds) is already known.
ifeq ($(WITH_GMS)$(if $(wildcard $(CROMITE_WEBVIEW_APK)),yes),trueyes)

include $(CLEAR_VARS)

LOCAL_MODULE := CromiteWebView
LOCAL_MODULE_CLASS := APPS
LOCAL_PRODUCT_MODULE := true
LOCAL_MULTILIB := both
# Keep Cromite's own signature (same package name as the stock webview, com.android.webview)
LOCAL_CERTIFICATE := PRESIGNED
LOCAL_OVERRIDES_PACKAGES := webview
LOCAL_REQUIRED_MODULES := \
        libwebviewchromium_loader \
        libwebviewchromium_plat_support

LOCAL_MODULE_TARGET_ARCH := arm arm64
LOCAL_SRC_FILES := prebuilt/arm64/SystemWebView.apk

LOCAL_PREBUILT_JNI_LIBS_arm := \
        @lib/armeabi-v7a/libwebviewchromium.so \
        @lib/armeabi-v7a/libcrashpad_handler_trampoline.so
LOCAL_PREBUILT_JNI_LIBS_arm64 := \
        @lib/arm64-v8a/libwebviewchromium.so \
        @lib/arm64-v8a/libcrashpad_handler_trampoline.so

include $(BUILD_PREBUILT)

else

# Not a microG build (or no APK): an empty placeholder, so the stock webview stays.
ifeq ($(WITH_GMS),true)
$(warning vendor/cromite: prebuilt/arm64/SystemWebView.apk missing (run vendor/cromite/update.sh); using the stock webview)
endif
include $(CLEAR_VARS)
LOCAL_MODULE := CromiteWebView
include $(BUILD_PHONY_PACKAGE)

endif
