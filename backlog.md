# Backlog

Top to bottom. Each item is done when its check passes.

## Done

- [x] Pond simulation, the same on every device from the same start
- [x] A window on Windows, with arrow keys, clicks and food
- [x] The pond keeps real time, however slowly it's drawn
- [x] The pond has depth: koi swim away and back, rise and dive, and food sinks

## Now: the 3D pond, in a browser

- [ ] `scene`: the camera, and the shapes of koi, stones, plants and the bed, all made in Blood
- [ ] Build it for `wasm32-unknown-unknown` with a small WebGL 2 layer. **Check:** a screenshot
- [ ] Koi that bend and swim, with patterns, fins you can see light through, and shine
- [ ] Water: color that deepens with distance, light rays, moving light on the bed, the surface line
- [ ] The cut: soil, stones and roots below the bed, sky and lily pads above
- [ ] Remote, keys, touch and mouse
- [ ] Measure the frame rate and download size, with settings for slow TVs
- [ ] A second build without SIMD for older TVs

## Next: Vulkan on Windows

- [ ] Compile the same shaders with `glslc`
- [ ] A window and a small Vulkan layer. **Check:** the same picture as the browser
- [ ] Remove the flat view

## Then: the unknowns

- [ ] Fire OS 7: a web view app with the browser build. Write down the Android version, processor type, Vulkan version and web view version of both TVs
- [ ] Fire OS 6: the same app
- [ ] Vega OS: does WebAssembly run in its web view? The simulator may answer this without a stick
- [ ] Samsung: package as a Tizen web app
- [ ] Samsung: a C# launcher that loads Blood as a native library. Find out which processor type and OpenGL ES version the TVs have
- [ ] LG: package as a webOS app
- [ ] Apple TV: a tvOS host with MoltenVK, first in the simulator on the Mac

## Then: one room

- [ ] Room server: join, order of screens, shared time, food
- [ ] Two windows on one PC, with a fish crossing between them
- [ ] A phone and a TV
- [ ] Joining with a short code, easy to enter with a remote

## Then: everything else

- [ ] Mac, Linux
- [ ] Android phone and tablet, native (the Pixel 6a is here to test on)
- [ ] iPhone and iPad
- [ ] Google TV
- [ ] Sound
- [ ] The video

## 32-bit ARM in Blood

- [x] Does Blood code run as 32-bit ARM at all? Yes, on the Pixel 6a (`spikes/arm32`)
- [ ] See whether Blood has an issue or plans for 32-bit, and ask before building it
- [ ] Add `armv7` Android to the compiler, in a separate copy of Blood
- [ ] Run `std`'s tests on a 32-bit device
- [ ] Soft-float ARM for Linux, for Samsung TVs
- [ ] An OpenGL ES layer for TVs without Vulkan

## Questions

- Which TVs are here besides the two Fire TVs: Samsung, LG, Apple TV, a new Vega stick?
