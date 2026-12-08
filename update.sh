#!/usr/bin/env bash
# Downloads the pinned Cromite SystemWebView release into prebuilt/arm64/.
# Bump TAG (and SHA256) to update: https://github.com/uazo/cromite/releases
#
# --if-needed: do nothing when the APK there already matches SHA256 (used by vendorsetup.sh,
# which runs on every `. build/envsetup.sh`). A verified APK leaves a .sha256 stamp next to it,
# so the ~300 MB file is hashed only once per download.
set -euo pipefail
TAG="${TAG:-v153.0.8010.37-11507ac1061b5ea227806f5e84db5a57df6ccf6a}"
SHA256="${SHA256:-dcb233a86d58ca922f8aa08dd4216c9158450866286d727a1358e502e935baa3}"
cd "$(dirname "$0")"
mkdir -p prebuilt/arm64
out=prebuilt/arm64/SystemWebView.apk
stamp=$out.sha256

if [ "${1:-}" = "--if-needed" ] && [ "$SHA256" != "-" ] && [ -f "$out" ]; then
    if [ "$(cat "$stamp" 2>/dev/null)" = "$SHA256" ]; then
        exit 0
    fi
    if echo "$SHA256  $out" | sha256sum -c --status -; then
        echo "$SHA256" > "$stamp"
        exit 0
    fi
    echo "vendor/cromite: $out is not Cromite $TAG; downloading it again"
    rm -f "$out"
fi

rm -f "$stamp"
echo "vendor/cromite: downloading Cromite $TAG (~300 MB)"
curl -fL --retry 3 -o "$out.tmp" "https://github.com/uazo/cromite/releases/download/$TAG/arm64_SystemWebView.apk"
if [ "$SHA256" != "-" ]; then
    echo "$SHA256  $out.tmp" | sha256sum -c -
fi
mv "$out.tmp" "$out"
[ "$SHA256" != "-" ] && echo "$SHA256" > "$stamp"
echo "Cromite $TAG -> $out"
