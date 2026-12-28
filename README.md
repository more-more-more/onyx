<div align="center">

<img src="assets/banner.png" alt="Onyx" width="100%">

<br>

**A script for Apocalypse Rising 2.**<br>
Combat, visuals, movement and looting in one menu.

[Quick start](#quick-start) · [Features](#features) · [Themes](#themes) · [Building](#building)

<br>

<img src="assets/menu.png" alt="The Onyx menu on the Weapons tab" width="720">

</div>

## Quick start

1. Put [`dist/Onyx.luau`](dist/Onyx.luau) in your executor's workspace folder.
2. Join the game and run:

   ```lua
   loadstring(readfile("Onyx.luau"))()
   ```

3. Press Continue on the warning, then <kbd>Right Shift</kbd> to show or hide the menu.

> [!WARNING]
> Onyx has no anti-cheat bypass, and it hooks functions the game checks. Expect it to be detected, and use an account you can afford to lose.

## Features

<table>
<tr>
<td width="33%" valign="top">

**Combat**

- Silent aim and ragebot
- Camera aim and aim assist
- Trigger bot and auto shoot
- Recoil, sway and fire modes
- Wallbang
- Instant and auto reload
- Hitbox expander
- Grenade aim

</td>
<td width="33%" valign="top">

**Visuals**

- Player and zombie ESP, chams
- Loot and vehicle ESP
- Radar
- Bullet tracers and hit markers
- Custom crosshair
- Lighting, sky and fog
- Weapon and character skins
- Free cam and aspect ratio

</td>
<td width="33%" valign="top">

**Miscellaneous**

- Fly, spider and bunny hop
- Walk on water
- Player, map and vehicle teleport
- Vehicle fly and handling
- Auto loot and auto consume
- Instant interact
- Staff and nearby player alerts
- Spectate and name hiding

</td>
</tr>
</table>

Most toggles can have a key: right-click the row. Settings holds configs, themes and the menu key.

Options your executor can't run are left out of the menu. For the full set it needs `hookfunction`, the `debug` upvalue functions, `setreadonly`, `getloadedmodules`, a drawing library and file access. Aim assist needs `mousemoverel`.

## Themes

<table>
<tr>
<td width="33%" align="center"><img src="assets/theme-rust-belt.png" alt="Rust Belt theme"><br>Rust Belt</td>
<td width="33%" align="center"><img src="assets/theme-quarantine.png" alt="Quarantine theme"><br>Quarantine</td>
<td width="33%" align="center"><img src="assets/theme-dead-of-night.png" alt="Dead of Night theme"><br>Dead of Night</td>
</tr>
</table>

There are more in Settings, where every colour can also be changed on its own.

## Which file

| File | Use it to |
| :-- | :-- |
| [`dist/Onyx.luau`](dist/Onyx.luau) | play Apocalypse Rising 2 |
| [`dist/Onyx_test.luau`](dist/Onyx_test.luau) | try the menu, aim assist and extras in any game |
| [`dist/Onyx_full_test.luau`](dist/Onyx_full_test.luau) | try every tab in any game, with AR2-only options locked |
| [`dist/readable`](dist/readable) | read any of them with its names and comments kept |

## Building

With [Rokit](https://github.com/rojo-rbx/rokit) installed:

```bash
rokit install
lune run Pipeline/Build.luau
```

That writes every file in `dist`. Edit `Source`, never `dist`.

```text
Source
├── main.luau               entry point
├── Tabs                    one folder per tab
│   ├── Order.json          the sidebar's order
│   └── Movement
│       ├── Menu.luau       the tab's switches and sliders
│       └── WaterWalk.luau  what they do, one file per feature
├── Game                    what the tabs share about AR2, and the loader
├── Core                    targeting, ballistics, shared setup
├── Outside                 what the full test uses in other games
└── Libraries/Interface     the menu library
Pipeline                    build script
```

To add a tab, make a folder in `Source/Tabs` with a `Menu.luau` and put its name in `Order.json`. Any other file in the folder is loaded as a feature.

## License

[GPL v3](LICENSE). Credits are in [NOTICE](NOTICE.md).
