#!/bin/bash
set -e
cd "$(dirname "$0")/.."
ROOT=$PWD
BASE=$ROOT/cm_work/base
RES=$ROOT/cyrilcodec-android/app/src/main/res
SRC=$ROOT/cyrilcodec-android/app/src/main/java
BT=/home/user/.tools/tc/sdk/build-tools/35.0.0
AJ=/home/user/.tools/tc/sdk/platforms/android-35/android.jar
JDK=/home/user/.tools/tc/jdk17

echo "[1/7] 同步资源"
cp $RES/layout/activity_main.xml $RES/layout/activity_stem.xml $RES/layout/item_cyr.xml $BASE/res/layout/
cp $RES/drawable/editor_bg.xml $RES/drawable/editor_card.xml $RES/drawable/scrim.xml $RES/drawable/fab_note.xml $BASE/res/drawable/
sed 's/name="AppTheme"/name="CyrTheme"/' $RES/values/styles.xml > $BASE/res/values/cyr_styles.xml

echo "[2/7] 构建 pass1"
java -jar $ROOT/toolchain/apktool.jar b $BASE -o $ROOT/cm_work/pass1.apk >/dev/null

echo "[3/7] 生成 R.java"
$BT/aapt2 dump resources $ROOT/cm_work/pass1.apk > /tmp/r_pass1.txt 2>/dev/null || true
python3 - <<'PY'
import re,os
ids={}
for line in open('/tmp/r_pass1.txt',encoding='utf-8',errors='ignore'):
    m=re.match(r'\s*resource (0x[0-9a-f]+) (\S+)/(\S+)',line)
    if m: ids[(m.group(2),m.group(3))]=m.group(1)
def ok(n): return re.fullmatch(r'[A-Za-z_][A-Za-z0-9_]*', n) is not None
lines=['package com.cyril.app;','','public final class R {']
for t in ('id','layout','drawable'):
    lines.append('    public static final class %s {'%t)
    for (tt,n),v in sorted(ids.items()):
        if tt==t and ok(n): lines.append('        public static final int %s = %s;'%(n,v))
    lines.append('    }')
lines.append('}')
os.makedirs('/tmp/merge/gen/com/cyril/app',exist_ok=True)
open('/tmp/merge/gen/com/cyril/app/R.java','w').write('\n'.join(lines))
print('  R ids:', sum(1 for k in ids if k[0]=='id'))
PY

echo "[4/7] 编译 Java"
rm -rf /tmp/merge/classes /tmp/merge/dexout && mkdir -p /tmp/merge/classes /tmp/merge/dexout
# onnxruntime 的 Java 类（aar 里的 classes.jar）——/tmp 被清过就重抽
ORT_AAR=$(find /home/user/.gradle -name "onnxruntime-android-1.20.0.aar" 2>/dev/null | head -1)
if [ ! -f /tmp/merge/ort/classes.jar ]; then
  mkdir -p /tmp/merge/ort && cd /tmp/merge/ort && unzip -o -q "$ORT_AAR" classes.jar && cd - >/dev/null
fi

# kotlin 编译桩（只为让 javac 认识 Function0/Unit，最终不进包）
mkdir -p /tmp/merge/kstub-src/kotlin/jvm/functions /tmp/merge/kstub
cat > /tmp/merge/kstub-src/kotlin/Unit.java <<'EOF'
package kotlin;
public final class Unit { public static final Unit INSTANCE = new Unit(); private Unit() {} }
EOF
cat > /tmp/merge/kstub-src/kotlin/jvm/functions/Function0.java <<'EOF'
package kotlin.jvm.functions;
public interface Function0<R> { R invoke(); }
EOF
cat > /tmp/merge/kstub-src/kotlin/jvm/functions/Function1.java <<'EOF'
package kotlin.jvm.functions;
public interface Function1<P1, R> { R invoke(P1 p1); }
EOF
$JDK/bin/javac -nowarn -source 1.8 -target 1.8 -d /tmp/merge/kstub $(find /tmp/merge/kstub-src -name "*.java") 2>&1 | grep -v "^Note:" || true

$JDK/bin/javac -nowarn -source 1.8 -target 1.8 -cp $AJ:/tmp/merge/ort/classes.jar:/tmp/merge/kstub -d /tmp/merge/classes \
  $(find $SRC /tmp/merge/gen -name "*.java") 2>&1 | grep -v "^Note:" || true
$JDK/bin/jar cf /tmp/merge/app.jar -C /tmp/merge/classes .
$BT/d8 --min-api 24 --lib $AJ --output /tmp/merge/dexout /tmp/merge/app.jar >/dev/null

echo "[5/7] 注入 dex / so / 模型"
cp /tmp/merge/dexout/classes.dex $BASE/classes15.dex
mkdir -p $BASE/lib/arm64-v8a $BASE/lib/armeabi-v7a
# 原生库：/tmp 被清过就重编（两份 ABI）
NDK=/home/user/.tools/tc/sdk/ndk/27.2.12479018/toolchains/llvm/prebuilt/linux-x86_64/bin
CXX_SRC=cyrilcodec-android/app/src/main/cpp
{  # 每次都用最新内核源码重编，避免用旧 .so
  mkdir -p /tmp/merge
  cp cyrlossless/include/cyl.h $CXX_SRC/cyl/cyl.h
  cp cyrlossless/src/*.h cyrlossless/src/*.c $CXX_SRC/cyl/ 2>/dev/null
  $NDK/aarch64-linux-android24-clang -shared -fPIC -O3 -std=c11 -D_GNU_SOURCE -Wl,-z,max-page-size=16384 \
    -I $CXX_SRC -I $CXX_SRC/cyl -o /tmp/merge/libcylcodec_arm64.so $CXX_SRC/cyl_jni.c $CXX_SRC/cyl/*.c -lm
  $NDK/armv7a-linux-androideabi24-clang -shared -fPIC -O3 -std=c11 -D_GNU_SOURCE -Wl,-z,max-page-size=16384 \
    -I $CXX_SRC -I $CXX_SRC/cyl -o /tmp/merge/libcylcodec_v7a.so $CXX_SRC/cyl_jni.c $CXX_SRC/cyl/*.c -lm
}

cp /tmp/merge/libcylcodec_arm64.so $BASE/lib/arm64-v8a/libcylcodec.so
cp /tmp/merge/libcylcodec_v7a.so  $BASE/lib/armeabi-v7a/libcylcodec.so
mkdir -p $BASE/assets
cp $ROOT/cyrilcodec-android/app/src/main/assets/encodec_enc.onnx $BASE/assets/
cp $ROOT/cyrilcodec-android/app/src/main/assets/encodec_dec.onnx $BASE/assets/

echo "[6/7] 重建 APK"
java -jar $ROOT/toolchain/apktool.jar b $BASE -o $ROOT/cm_work/merged-unsigned.apk >/dev/null

echo "[7/7] 对齐 + 签名"
$BT/zipalign -P 16 -f 4 $ROOT/cm_work/merged-unsigned.apk $ROOT/cm_work/merged-aligned.apk
KS=$ROOT/cm_work/cyrmerge.keystore
[ -f $KS ] || $JDK/bin/keytool -genkeypair -keystore $KS -storepass cyrilcodec -keypass cyrilcodec -alias cyr \
  -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Cyril Merge, O=Cyril, C=CN" >/dev/null 2>&1
$BT/apksigner sign --ks $KS --ks-pass pass:cyrilcodec --key-pass pass:cyrilcodec \
  --out $ROOT/CyrilMusic-CYR-CYL-v2.apk $ROOT/cm_work/merged-aligned.apk
$BT/apksigner verify --print-certs $ROOT/CyrilMusic-CYR-CYL-v2.apk | head -3
ls -lh $ROOT/CyrilMusic-CYR-CYL-v2.apk
