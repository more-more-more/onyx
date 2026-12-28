<p align="center">
  <img src="assets/banner.png" alt="Onyx" width="100%">
</p>

<p align="center">An Apocalypse Rising 2 script.</p>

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

`dist/Onyx_test.luau` also loads outside AR2, where only Aim Assist, aspect ratio and join/leave logs start.

> There is no anti-cheat bypass and the script hooks functions the game checks, so expect it to be detected.

## Build

```bash
rokit install
cp Pipeline/pcmp.example.json Pipeline/pcmp.json
lune run Pipeline/Build.luau Pipeline/pcmp.json All
```

## Layout

| Path | Contents |
| --- | --- |
| `Source/Routes/AR2/Interface` | menu tabs and toggles |
| `Source/Routes/AR2/Features` | what the toggles do |
| `Source/Core` | targeting, ballistics, shared setup |
| `Source/Libraries` | menu library and themes |
| `assets` | logo and banner |

License: [GPL v3](LICENSE). Credits: [NOTICE](NOTICE.md).
