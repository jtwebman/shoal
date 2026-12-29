# Backlog

Top to bottom. Each item is done when its check passes.

## Now: one koi on Windows

- [ ] Workspace with the `pond` library and the `shoal` app, pinned to Blood 0.0.25
- [ ] Pond: a koi swims, turns gradually and stays in the water. **Check:** tests, and the same start always gives the same pond
- [ ] Pond: food drops, the nearest koi go for it and eat it
- [ ] App: draw the water and the koi. **Check:** a screenshot
- [ ] App: arrow keys steer, Enter drops food, click and touch drop food where you press

## Next: the browser

- [ ] Build `shoal` for `wasm32-unknown-unknown` and run it with `ui.web`
- [ ] Check that it draws with 2D canvas when WebGPU is off, because TVs won't have it
- [ ] Measure the frame rate and download size
- [ ] A second build without SIMD for older TVs

## Then: the unknowns

- [ ] Fire OS 7: a web view app with the browser build. Write down the Android version, processor type, Vulkan version and web view version of both TVs
- [ ] Fire OS 6: the same app
- [ ] Vega OS: does WebAssembly run in its web view? The simulator may answer this without a stick
- [ ] Samsung: package as a Tizen app
- [ ] LG: package as a webOS app
- [ ] Apple TV: a tvOS host based on `ui.ios`, first in the simulator on the Mac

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
- [ ] The look: ripples, shadows, lily pads, different koi
- [ ] Sound
- [ ] The video

## 32-bit ARM in Blood

- [x] Does Blood code run as 32-bit ARM at all? Yes, on the Pixel 6a (`spikes/arm32`)
- [ ] See whether Blood has an issue or plans for 32-bit, and ask before building it
- [ ] Add `armv7` Android to the compiler, in a separate copy of Blood
- [ ] Run `std`'s tests on a 32-bit device
- [ ] Decide on OpenGL ES, once we know what the two Fire TVs support

## Questions

- Which TVs are here besides the two Fire TVs: Samsung, LG, Apple TV, a new Vega stick?
