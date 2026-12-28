<p align="center">
  <img src="assets/banner.png" alt="Onyx" width="100%">
</p>

<p align="center">An Apocalypse Rising 2 script.</p>

<p align="center">
  <img src="assets/menu.png" alt="The Onyx menu, Weapons tab" width="640">
</p>

## Features

| | |
| --- | --- |
| **Combat** | silent aim, ragebot, camera aim, aim assist, hitbox expander, gun options |
| **Visuals** | player, zombie, loot and vehicle ESP, radar, world and camera options, cosmetics |
| **Movement** | fly, free cam, driving |
| **Utility** | inventory tools, spectate, warnings, configs and themes |

## Run

Put `dist/Onyx.luau` in your executor's workspace folder:

```lua
loadstring(readfile("Onyx.luau"))()
```

Right Shift opens the menu.

`dist/Onyx_test.luau` also loads outside AR2, where it shows only the tabs that work there: Aim Assist, Extras and Settings.

> There is no anti-cheat bypass and the script hooks functions the game checks, so expect it to be detected.

`dist/readable` holds the same two scripts with their names, layout and comments kept. Read those; run the ones above, which are small enough to load everywhere.

## Build

```bash
rokit install
lune run Pipeline/Build.luau
```

Format with `stylua Source Pipeline` before you commit.

## Layout

| Path | Contents |
| --- | --- |
| `Source/main.luau` | entry point |
| `Source/Core` | targeting, ballistics, shared setup |
| `Source/Routes/AR2/Features` | what the toggles do |
| `Source/Routes/AR2/Interface` | menu tabs and toggles |
| `Source/Libraries/Interface` | menu library: `Theme` for colours and sizes, `Section` for elements, `Window` for everything around them |
| `Pipeline` | build script |

License: [GPL v3](LICENSE). Credits: [NOTICE](NOTICE.md).
