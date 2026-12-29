# Shoal

One koi pond across every screen you own, written in Blood.

Each device shows a piece of the same water. A fish swims off the edge of your phone, onto the TV, then across to the laptop. Tap, click or press OK on the remote to drop food, and fish come from every screen.

**Done means:** a short video of one fish crossing ten devices, all running the same Blood code.

## Why this app

- One shot proves that Blood runs anywhere, with no explaining.
- It needs only four directions and one button, so it works with a TV remote, a finger, a mouse or a keyboard.
- There's little to build per platform: open a window, pass on input, draw.

## How it works

- **The pond (`pond`)** is a simulation in plain Blood. It uses whole numbers only, with no clock, files or network, so every device computes exactly the same pond from the same start.
- **The app (`shoal`)** draws the pond with Blood's `ui` package and turns input into pond events.
- **The room** is a small Blood server. Devices share the time, who is in the room and in what order, and where food lands. They never send fish positions. It uses WebSocket, because that's what TV web apps have.
- **Hosts** are thin wrappers, one per platform.

## Platforms

"Checked" means we ran something. Everything else comes from reading docs or source.

| Device | Route | What we know |
|---|---|---|
| Windows | Native, Direct3D 12 | Blood's UI support is experimental |
| Mac | Native, Metal | macOS 15 or newer, Apple chips |
| Linux | Native, Vulkan | Needs wgpu-native v29 |
| iPhone, iPad | Native | iOS 17.4 or newer. Built on a Mac |
| Android phones, tablets | Native, Vulkan 1.1 | 64-bit, Android 9 or newer |
| Apple TV | Native | Blood compiles for tvOS, but `ui` has no tvOS host. We write one from the iOS host. There's no web view to fall back on |
| Google TV | Native on 64-bit, otherwise web view | |
| Fire OS 7 and 6 | Web view first, native 32-bit later | Most Fire TVs run 32-bit apps. See below |
| Vega OS (new Fire TV sticks) | Web view | Can load pages from the app. WebAssembly isn't confirmed. WebGPU isn't supported |
| Samsung (Tizen) | Web app | 2023 and newer should run the normal build. Older ones need a build without SIMD |
| LG (webOS) | Web app | Same as Samsung |
| Browsers | WebAssembly | Blood's web renderer uses WebGPU, or 2D canvas without it |

Not doing: Roku, Fire OS 5.

Maybe later: Vizio, VIDAA (Hisense), Vision Pro, Apple Watch.

## 32-bit ARM

**Checked on 2026-12-29:** Blood code runs as a 32-bit ARM program. We took the LLVM code that Blood 0.0.25 emits for `wasm32`, changed its target to ARMv7 Android 7.1, compiled it with the Android NDK and ran it on a Pixel 6a. All four checks passed, the same as on Windows. `spikes/arm32` repeats it.

That was a shortcut, not a target. The program could only compute: no files, network, threads or drawing. A real target needs:

1. An `armv7` Android row in the compiler, with its calling convention and system call numbers.
2. `std` checked against 32-bit Android: files, sockets, time, threads.
3. Drawing. Blood's Android host needs Vulkan 1.1 and Android 9. Fire OS 6 is Android 7.1, and the TVs may not have Vulkan 1.1, so this may need an OpenGL ES renderer.

It goes through LLVM. Blood's own backend is already in the source (`dev_x64` and `dev_arm64`), but only for 64-bit development builds.

The web view gets us onto the Fire TVs sooner, so it comes first.

## Risks

- **Apple TV** has the most new code and no fallback.
- **WebAssembly on Vega OS** may not work. If so, we'd need Amazon's C++ support, which is in open beta.
- **Slow TVs:** 2D canvas on a cheap TV may not hold a smooth frame rate. Measure early and keep the drawing simple.
- **Blood is pre-alpha** and changes almost daily. We pin 0.0.25 and upgrade on purpose.

## Order

1. One koi on Windows, steered with the arrow keys, with the pond tested.
2. The same koi in a browser.
3. The unknowns: Apple TV, Vega OS, Samsung or LG, Fire OS 7 and 6.
4. Two devices in one room, with a fish crossing between them.
5. The other platforms.
6. The look, the sound and the video.
