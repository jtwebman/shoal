#!/bin/bash
# Builds spike.blood for 32-bit ARM Android and runs it on a connected device. See README.md.
set -euo pipefail
cd "$(dirname "$0")"
: "${NDK:?set NDK to the folder with clang in it}"
ADB=${ADB:-adb}
out=build; rm -rf "$out"; mkdir -p "$out/arm"

blood build spike.main -o "$out/host.exe"
r=0; "$out/host.exe" || r=$?
echo "this computer: $r (15 = all pass)"

BLOOD_CPU=-mno-simd128 blood build spike.main --target wasm32-unknown-unknown --emit ir -o "$out/ir"
for f in "$out"/ir/*.ll; do
  sed -E \
    -e 's/^target triple = .*/target triple = "armv7-none-linux-androideabi25"/' \
    -e 's/^target datalayout = .*/target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"/' \
    -e 's/"target-features"="[^"]*"//g; s/"target-cpu"="[^"]*"//g; s/"wasm-[a-z-]+"="[^"]*"//g' \
    -e 's/@llvm\.wasm\.memory\.(size|grow)\.i32/@shim_mem_\1/g; s/i32 immarg/i32/g' \
    -e 's/@main\(/@blood_main(/g' "$f" > "$out/arm/$(basename "$f")"
done
# Blood's own memset and friends would call themselves here, so use Android's.
for s in memset memcpy memmove memcmp memchr strlen strcmp; do
  sed -i -E "s/@$s\(/@bw_$s(/g" $(grep -lE "^define [^@]*@$s\(" "$out"/arm/*.ll)
done
cc="$NDK/clang --target=armv7a-linux-androideabi25 -mfpu=neon -O2"
ls "$out"/arm/*.ll | xargs -P4 -I{} $cc -fPIC -Wno-override-module -c {} -o {}.o
$cc -fPIE -pie shim.c "$out"/arm/*.o -o "$out/spike32"

export MSYS_NO_PATHCONV=1
"$ADB" push "$out/spike32" /data/local/tmp/blood-spike32
"$ADB" shell 'chmod 755 /data/local/tmp/blood-spike32; /data/local/tmp/blood-spike32; echo "device: $? (15 = all pass)"; rm /data/local/tmp/blood-spike32'
