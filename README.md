# Onyx

An Apocalypse Rising 2 script: combat, visuals, movement, vehicle and inventory features.

Modified from [Citadelle](https://github.com/wis-hh/citadelle) by wis-hh and licensed under the GNU GPL v3, see `LICENSE`.
Changes (December 2026): removed the anti-cheat guard, the state report rewriting, instant hit, no spread and the
updater; added a mouse-movement aim assist, aspect ratio and join/leave logs; renamed, resized the menu, added themes.

There is no anti-cheat bypass and the script hooks functions the game checks, so expect it to be detected.

## Build

```bash
rokit install
cp Pipeline/pcmp.example.json Pipeline/pcmp.json
lune run Pipeline/Build.luau Pipeline/pcmp.json Debug
```

The output is `Build/Debug.luau`. A prebuilt copy is in `dist/Onyx.luau`.

## Layout

| Path | What is there |
| --- | --- |
| `Source/Routes/AR2/Interface` | menu tabs and toggles |
| `Source/Routes/AR2/Features` | what the toggles do |
| `Source/Core` | targeting, ballistics, shared setup |
| `Source/Libraries/Interface.luau` | menu library, `Themes` and `Metrics` near the top |

## Test build

`dist/Onyx_test.luau` (the `Test` configuration) loads in any game and prints what loaded or failed to the console.
Only features that do not depend on AR2's modules can be expected to work outside AR2.
