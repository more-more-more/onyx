# Stratos

An Apocalypse Rising 2 script: ESP, loot and vehicle visuals, radar, cosmetics and a camera aimbot.

Modified from [Citadelle](https://github.com/wis-hh/citadelle) by wis-hh and licensed under the GNU GPL v3, see `LICENSE`.
Changes (December 2026): removed the combat, misc and hook modules, the anti-cheat bypass and the updater; added a new
camera aimbot, aspect ratio and join/leave logs; renamed, resized the menu and added themes.

There is no anti-cheat bypass. The game may detect this script and ban the account.

## Build

```bash
rokit install
cp Pipeline/pcmp.example.json Pipeline/pcmp.json
lune run Pipeline/Build.luau Pipeline/pcmp.json Debug
```

The output is `Build/Debug.luau`. A prebuilt copy is in `dist/Stratos.luau`.

## Layout

| Path | What is there |
| --- | --- |
| `Source/Routes/AR2/Interface` | menu tabs and toggles |
| `Source/Routes/AR2/Features` | what the toggles do |
| `Source/Core` | targeting, ballistics, shared setup |
| `Source/Libraries/Interface.luau` | menu library, `Themes` and `Metrics` near the top |

## Test build

`dist/Stratos_test.luau` (the `Test` configuration) loads in any game and prints what loaded or failed to the console.
Only features that do not depend on AR2's modules can be expected to work outside AR2.
