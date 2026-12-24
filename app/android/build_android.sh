#!/usr/bin/env bash
# 构建 Android APK（无需 Gradle）：aapt2 + javac + d8 + zipalign + apksigner
set -e
ROOT="C:/Users/1/WorkBuddy/2026-12-23-21-32-21"
TOOLS="C:/Users/1/Documents/deepseek-harness/default-workspace/mios-tools"
BT="$TOOLS/android-sdk/build-tools/34.0.0"
AJ="$TOOLS/android-sdk/platforms/android-34/android.jar"
JAVA="$TOOLS/jdk17/jdk-17.0.21.1+2/bin/java.exe"
JAVAC="$TOOLS/jdk17/jdk-17.0.21.1+2/bin/javac.exe"
KEYTOOL="$TOOLS/jdk17/jdk-17.0.21.1+2/bin/keytool.exe"
PROJ="$ROOT/app/android"
WEB="$ROOT/app/web"
B="$PROJ/build"
DIST="$ROOT/dist"
KS="$PROJ/xc.keystore"
KS_PASS="xiaochen2026"
export JAVA_HOME="$TOOLS/jdk17/jdk-17.0.21.1+2"
export PATH="/c/Users/1/Documents/deepseek-harness/default-workspace/mios-tools/jdk17/jdk-17.0.21.1+2/bin:$PATH"

rm -rf "$B"
mkdir -p "$B/gen" "$B/classes" "$B/dex" "$B/assets/www" "$DIST"

# 1) 拷贝网页资源到 assets/www
cp "$WEB"/index.html "$WEB"/styles.css "$WEB"/params.js "$WEB"/models.js "$WEB"/protocol.js "$WEB"/app.js "$WEB"/ble_shim.js "$B/assets/www/"

# 2) 编译资源
"$BT/aapt2.exe" compile --dir "$PROJ/res" -o "$B/res.zip"

# 3) 链接资源 + 打包 assets → 未签名 base.apk，同时生成 R.java
"$BT/aapt2.exe" link -o "$B/base.apk" -I "$AJ" \
  --manifest "$PROJ/AndroidManifest.xml" \
  -R "$B/res.zip" -A "$B/assets" \
  --java "$B/gen" \
  --min-sdk-version 23 --target-sdk-version 34 \
  --version-code 24 --version-name 1.2.3 \
  --auto-add-overlay

# 4) 编译 Java
"$JAVAC" -encoding UTF-8 -source 8 -target 8 -Xlint:-options -nowarn \
  -bootclasspath "$AJ" -classpath "$AJ" \
  -d "$B/classes" \
  $(find "$PROJ/src" "$B/gen" -name '*.java')

# 5) dex
"$BT/d8.bat" --min-api 23 --lib "$AJ" --output "$B/dex" $(find "$B/classes" -name '*.class')

# 6) 把 classes.dex 追加到 APK 根目录
python - "$B/base.apk" "$B/dex/classes.dex" <<'PY'
import sys, zipfile
apk, dex = sys.argv[1], sys.argv[2]
z = zipfile.ZipFile(apk, 'a', zipfile.ZIP_DEFLATED)
z.write(dex, 'classes.dex')
z.close()
print('classes.dex added:', len(open(dex,'rb').read()), 'bytes')
PY

# 7) 对齐
"$BT/zipalign.exe" -f 4 "$B/base.apk" "$B/aligned.apk"

# 8) 签名（首次自动生成 keystore）
if [ ! -f "$KS" ]; then
  "$KEYTOOL" -genkeypair -keystore "$KS" -alias xc -keyalg RSA -keysize 2048 -validity 10000 \
    -storepass "$KS_PASS" -keypass "$KS_PASS" \
    -dname "CN=Ninebot Tuner, OU=BLE Tuning, O=NinebotTuner, L=China, C=CN"
fi
OUT="$DIST/NinebotTuner-v1.2.3.apk"
"$JAVA" -jar "$BT/lib/apksigner.jar" sign --ks "$KS" --ks-key-alias xc \
  --ks-pass "pass:$KS_PASS" --key-pass "pass:$KS_PASS" \
  --v1-signing-enabled true --v2-signing-enabled true \
  --out "$OUT" "$B/aligned.apk"

# 9) 校验
"$JAVA" -jar "$BT/lib/apksigner.jar" verify --verbose --print-certs "$OUT" | head -12
ls -la "$OUT"
echo "APK OK -> $OUT"
