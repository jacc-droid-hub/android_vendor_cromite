# Sourced by build/envsetup.sh from the top of the tree: fetch the pinned Cromite APK if it is
# missing or out of date, like lineageos4microg's vendor/partner_gms does for the microG APKs.
# Runs in a child shell so a failed download (offline, say) only warns; the build then keeps
# the stock webview.
bash vendor/cromite/update.sh --if-needed || \
    echo "vendor/cromite: download failed; run vendor/cromite/update.sh before a microG build" >&2
