# Blood on 32-bit ARM

Blood 0.0.25 has no 32-bit ARM target, but it does have a 32-bit one: WebAssembly. This takes the LLVM code Blood emits for `wasm32`, changes its target to ARMv7 Android 7.1, and compiles it with the Android NDK.

It worked on a Pixel 6a on 2026-12-29. All four checks passed (recursion, lists, text, maps), the same as on Windows.

It only shows that the compiled code is right. There are no files, network, threads or drawing, and memory is a fixed 64 MB block.

```sh
NDK=path/to/ndk/toolchains/llvm/prebuilt/HOST/bin sh run32.sh
```

It runs on the device `adb` finds. Set `ANDROID_SERIAL` if there's more than one.
