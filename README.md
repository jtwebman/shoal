# Shoal

One koi pond across every screen you own, written in [Blood](https://github.com/anomalyco/blood).

![Nine koi in a pond, seen from above](docs/pond.png)

The goal is a fish that swims off your phone, onto the TV, then across to the laptop, with every device running the same Blood code: Windows, Mac, Linux, iPhone, iPad, Android, Apple TV, Google TV, Fire TV, Samsung and LG.

> [!NOTE]
> **Just started.** Today it's one pond in one window, tested on Windows. Next comes a 3D pond seen from the side, in the browser and with Vulkan, then the TVs. The [plan](plan.md) says how, and the [backlog](backlog.md) says what's next.

## Try it

You need [Blood 0.0.25](https://github.com/anomalyco/blood#get-started) and what its [`ui` package](https://github.com/anomalyco/blood/tree/HEAD/pkg/ui#add-it-to-a-project) needs on your system.

```sh
blood run shoal.main        # open the pond
blood test                  # run the tests
blood run shoal.snap.main   # draw it to shoal.png
```

Arrow keys steer the first koi. Click to drop food, or press Enter or Space.

## How it's built

- `pond/` is the simulation. It uses whole numbers only, so every device gets exactly the same pond.
- `app/` draws it and handles input.
- `spikes/` holds experiments, such as [running Blood on 32-bit ARM](spikes/arm32).

## License

[MIT](LICENSE)
