# Shoal

One koi pond across every screen you own, written in Blood.

You see the pond in 3D from the side, as if someone had cut a slice out of it: light and lily pads above, stones and plants below. Each device shows a piece of the same water. A fish swims off the edge of your phone, onto the TV, then across to the laptop. Tap, click or press OK on the remote to drop food, and fish come from every screen.

**Done means:** a short video of one fish crossing ten devices, all running the same Blood code.

## Why this app

- One shot proves that Blood runs anywhere, with no explaining.
- It needs only four directions and one button, so it works with a TV remote, a finger, a mouse or a keyboard.
- There's little to build per platform: open a window, pass on input, draw.

## How it works

- **The pond (`pond`)** is a simulation in plain Blood. It uses whole numbers only, with no clock, files or network, so every device computes exactly the same pond from the same start. Koi swim into the distance, rise and dive, and food sinks.
- **The scene** turns the pond into 3D: the shapes of the fish, stones and plants, how they move, the camera and the light. It's all Blood, and the same on every device.
- **Two thin GPU layers** draw the scene: Vulkan for native apps and WebGL 2 for web apps. Both use one set of GLSL shaders. Blood's `ui` package only draws flat shapes, so we need our own.
- **The app (`shoal`)** is the flat view from above that we started with. It goes away once Vulkan works on Windows.
- **The room** is a small Blood server. Devices share the time, who is in the room and in what order, and where food lands. They never send fish positions. It uses WebSocket, because that's what TV web apps have.
- **Hosts** are thin wrappers, one per platform.

## Platforms

"Checked" means we ran something. Everything else comes from reading docs or source.

| Device | Route | What we know |
|---|---|---|
| Windows | Native, Vulkan | |
| Mac | Native, Vulkan through MoltenVK | macOS 15 or newer, Apple chips |
| Linux | Native, Vulkan | |
| iPhone, iPad | Native, Vulkan through MoltenVK | iOS 17.4 or newer. Built on a Mac |
| Android phones, tablets | Native, Vulkan 1.1 | 64-bit, Android 9 or newer |
| Apple TV | Native, Vulkan through MoltenVK | Blood compiles for tvOS. We write the host. There's no web view to fall back on |
| Google TV | Native on 64-bit, otherwise web view | |
| Fire OS 7 and 6 | Web view first, native 32-bit later | Most Fire TVs run 32-bit apps. See below |
| Vega OS (new Fire TV sticks) | Web view | Can load pages from the app. WebAssembly isn't confirmed. WebGPU isn't supported |
| Samsung (Tizen) | Web app first, then native | Flutter runs its native engine on Samsung TVs from 2021 on, started by a small C# app. Blood could do the same with OpenGL ES, since Flutter doesn't use Vulkan there. It probably needs 32-bit ARM, soft-float |
| LG (webOS) | Web app | Same as Samsung |
| Browsers | WebAssembly | Blood's web renderer uses WebGPU, or 2D canvas without it |

Not doing: Roku, Fire OS 5.

Maybe later: Vizio, VIDAA (Hisense), Vision Pro, Apple Watch.

## 32-bit ARM

**Checked on 2026-12-29:** Blood code runs as a 32-bit ARM program. We took the LLVM code that Blood 0.0.25 emits for `wasm32`, changed its target to ARMv7 Android 7.1, compiled it with the Android NDK and ran it on a Pixel 6a. All four checks passed, the same as on Windows. `spikes/arm32` repeats it.

That was a shortcut, not a target. The program could only compute: no files, network, threads or drawing. A real target needs:

1. An `armv7` Android row in the compiler, with its calling convention and system call numbers.
2. `std` checked against 32-bit Android: files, sockets, time, threads.
3. Drawing with OpenGL ES where there's no Vulkan. It's close to WebGL 2, so the shaders carry over.
4. For Samsung, a second version for Linux with the soft-float calling convention.

It goes through LLVM. Blood's own backend is already in the source (`dev_x64` and `dev_arm64`), but only for 64-bit development builds.

It would open up both Fire TV and Samsung, so it's worth doing. The web version gets us onto those TVs sooner, so it comes first.

## Risks

- **Apple TV** has the most new code and no fallback.
- **WebAssembly on Vega OS** may not work. If so, we'd need Amazon's C++ support, which is in open beta.
- **Slow TVs:** cheap TVs have weak graphics chips. Measure early, and be able to turn effects and resolution down.
- **Blood is pre-alpha** and changes almost daily. We pin 0.0.25 and upgrade on purpose.

## Order

1. The pond, tested, in a window on Windows. **Done.**
2. The 3D pond in a browser with WebGL 2, until it looks amazing.
3. The same on Windows with Vulkan.
4. The unknowns: Apple TV, Vega OS, Samsung or LG, Fire OS 7 and 6.
5. Two devices in one room, with a fish crossing between them.
6. The other platforms.
7. Sound and the video.
