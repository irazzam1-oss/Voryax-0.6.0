#!/usr/bin/env bash
# Membangun APK Voryax dari web/index.html (Debian/Ubuntu).
# Paket: aapt apksigner zipalign dalvik-exchange android-sdk-platform-23 openjdk-17-jdk-headless
set -euo pipefail
cd "$(dirname "$0")"
AJ=${ANDROID_JAR:-/usr/lib/android-sdk/platforms/android-23/android.jar}
KS=${KEYSTORE:-debug.keystore}; KP=${KEYPASS:-android}
[ -f "$KS" ] || keytool -genkeypair -keystore "$KS" -storepass "$KP" -alias key -keypass "$KP" -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Voryax Dev" 2>/dev/null
rm -rf build assets && mkdir -p build/classes build/gen assets
cp ../web/index.html assets/index.html
aapt package -f -M AndroidManifest.xml -S res -A assets -I "$AJ" -J build/gen -F build/app.unsigned.apk --min-sdk-version 21 --target-sdk-version 34 -0 arsc
javac --release 8 -Xlint:-options -cp "$AJ" -d build/classes src/id/belajar/matematika/*.java $(find build/gen -name R.java)
dalvik-exchange --dex --min-sdk-version=21 --output=build/classes.dex build/classes
(cd build && aapt add app.unsigned.apk classes.dex >/dev/null && zipalign -f -p 4 app.unsigned.apk app.aligned.apk)
apksigner sign --ks "$KS" --ks-pass "pass:$KP" --key-pass "pass:$KP" --out build/Voryax.apk build/app.aligned.apk
echo "Selesai: android/build/Voryax.apk"
