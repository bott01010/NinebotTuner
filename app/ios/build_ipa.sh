#!/usr/bin/env bash
# 在 WSL(Ubuntu) 中用 xtool 交叉编译「原厂控蓝牙调参」iOS 版并打包未签名 IPA。
# 用法（在 WSL 里执行）：bash app/ios/build_ipa.sh
# 产物：dist/XiaoChenControl-v1.0.7-unsigned.ipa（同时保留在 ~/xiaochen-ctrl/xtool/XiaoChenControl.ipa）
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$HERE/../.." && pwd)"
WORK="${XC_WORK:-$HOME/xiaochen-ctrl}"

export PATH="/opt/swift-6.4.3-RELEASE-ubuntu24.04/usr/bin:$PATH"
unset http_proxy https_proxy HTTP_PROXY HTTPS_PROXY all_proxy ALL_PROXY

echo "== 同步工程: $HERE -> $WORK =="
mkdir -p "$WORK"
rsync -a --delete --exclude .build --exclude xtool --exclude .bsp --exclude icon.html "$HERE/." "$WORK/"

cd "$WORK"
echo "== xtool dev build -c release --ipa =="
xtool dev build -c release --ipa

IPA="$WORK/xtool/XiaoChenControl.ipa"
[ -f "$IPA" ] || { echo "未找到 IPA: $IPA" >&2; ls -la "$WORK/xtool" 2>/dev/null || true; exit 1; }

mkdir -p "$ROOT/dist"
OUT="$ROOT/dist/NinebotTuner-v1.7.3-unsigned.ipa"
cp "$IPA" "$OUT"
echo "== 产物: $OUT =="
ls -la "$OUT"
sha256sum "$OUT"
