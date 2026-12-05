#!/usr/bin/env bash
# Downloads the pinned Cromite SystemWebView release into prebuilt/arm64/.
# Bump TAG (and SHA256) to update: https://github.com/uazo/cromite/releases
set -euo pipefail
TAG="${TAG:-v153.0.8010.37-11507ac1061b5ea227806f5e84db5a57df6ccf6a}"
SHA256="${SHA256:-dcb233a86d58ca922f8aa08dd4216c9158450866286d727a1358e502e935baa3}"
cd "$(dirname "$0")"
mkdir -p prebuilt/arm64
out=prebuilt/arm64/SystemWebView.apk
curl -fL --retry 3 -o "$out.tmp" "https://github.com/uazo/cromite/releases/download/$TAG/arm64_SystemWebView.apk"
if [ "$SHA256" != "-" ]; then
    echo "$SHA256  $out.tmp" | sha256sum -c -
fi
mv "$out.tmp" "$out"
echo "Cromite $TAG -> $out"
