<div align="center">

# 🌃 Night Drive

**A synthwave theme for [Tern](https://docs.stencil.so/tern/).**<br>
Neon shows only where your focus is. Tiles are square, tabs are flat, and the rest stays calm.

![Tern theme](https://img.shields.io/badge/Tern-theme-ff5cc8?style=flat-square&labelColor=140f1f)
![Dark and light](https://img.shields.io/badge/mode-dark%20%2B%20light-36f9f6?style=flat-square&labelColor=140f1f)
![Pure CSS](https://img.shields.io/badge/pure-CSS-6e8bff?style=flat-square&labelColor=140f1f)
![macOS](https://img.shields.io/badge/macOS-supported-72f1b8?style=flat-square&labelColor=140f1f)
![MIT license](https://img.shields.io/badge/license-MIT-ff7edb?style=flat-square&labelColor=140f1f)

<img src="assets/overview.png" alt="Night Drive in Tern: a mono file tree, a shell with the 16 ANSI colors and a build log above a demo agent turn with mono tool calls, the theme file on the right, a pink and cyan frame on the focused pane, flat mono tabs on top" width="100%">

</div>

---

## ✨ Highlights

- 🎯 **Neon on focus.** The focused pane gets a 2 px frame: pink on the top and left edges, cyan on the right and bottom. The active tab gets the same pink-to-cyan line. Everything else stays quiet.
- 🟪 **Square everything.** Every corner is square, after [Omarchy](https://github.com/omacom/omarchy): tiles, buttons, badges, dots, radios and avatars. Only turning spinners stay round.
- 📑 **Flat tab cells.** Tabs are 240 px cells with 1 px dividers, in a mono font. Hover is an 8 % fill, a pressed tab 22 %. The active tab gets a 14 % pink-to-cyan tint, the colors of the focus frame.
- 🌈 **Neon palette.** Hot pink, neon cyan and electric blue on night purple, tuned for contrast on every surface.
- 🧘 **No noise.** There is no glow, no blur, no sun and no grid floor. Motion shows only where it has a meaning: a 539 ms fade when the focus moves, and no fade when Reduce Motion is on.

## 🎨 Palette

Each color has one job. A color that means "focus" never means "data".

| | Color | Hex | Job |
|:-:|---|---|---|
| ![](https://placehold.co/18x18/ff5cc8/ff5cc8.png) | **Hot pink** | `#ff5cc8` | Focus and input: the pane frame, the cursor, the selection, the composer, the active tab tint, the selected row |
| ![](https://placehold.co/18x18/36f9f6/36f9f6.png) | **Neon cyan** | `#36f9f6` | Live state: a working tab. Also the second color of the focus marker: the frame, the tab line, the tab tint |
| ![](https://placehold.co/18x18/6e8bff/6e8bff.png) | **Electric blue** | `#6e8bff` | omp data and highlights: charts, bullets, the model chip, working agents |
| ![](https://placehold.co/18x18/ece6f5/ece6f5.png) | **Lavender white** | `#ece6f5` | Text and chat headings |
| ![](https://placehold.co/18x18/72f1b8/72f1b8.png) | **Mint** | `#72f1b8` | Success |
| ![](https://placehold.co/18x18/fede5d/fede5d.png) | **Sun yellow** | `#fede5d` | Warning, waiting |
| ![](https://placehold.co/18x18/fe4450/fe4450.png) | **Red** | `#fe4450` | Error |
| ![](https://placehold.co/18x18/140f1f/140f1f.png) | **Night** | `#140f1f` | The page behind the tiles |
| ![](https://placehold.co/18x18/1c1629/1c1629.png) | **Dusk** | `#1c1629` | Terminal and pane background |

Text uses 4 levels of lavender gray, from `#ece6f5` to `#8d84a2`. Each level has at least 4.5:1 contrast (WCAG AA) on the page, the terminal, code blocks and menus, so dim text stays readable at small sizes. Syntax operators and punctuation use the lowest level.

## ☀️ Night Drive Light

<div align="center">
<img src="assets/overview-light.png" alt="Night Drive Light in Tern: a dusk purple frame around lavender paper panes, the active tab as a full pink-to-cyan neon fill, and the focused pane in a pink and cyan frame on the dusk" width="100%">
</div>

On light paper, neon text is hard to read: neon cyan on white is 1.3:1. So the light theme puts the neon where it can shine, on a dusk frame, and keeps the panes as calm paper with dark ink.

- 🌆 **Dusk frame.** The tab bar, the gutter between the tiles and the status line are dusk purple (L\* 24). The active tab is a full pink-to-cyan fill, and the focused pane gets the dark theme's pink and cyan frame, both at night brightness. You never read on the dusk: every pane, the Files pane too, is paper.
- 🖍️ **Neon as highlighter inside.** In the panes the neon is only a fill: the selection and the selected row are a pink tint under ink.
- 🔤 **Ink for text.** Text, syntax, state and ANSI colors are dark inks of the same hues, at 4.5:1 or more (WCAG AA) on the bare surfaces.
- 👀 **Less glare.** No surface is pure white. The terminal is L\* 96, and the dusk frame halves the jump that a night frame would make.

| | Color | Hex | Job |
|:-:|---|---|---|
| ![](https://placehold.co/18x18/ff5cc8/ff5cc8.png) | **Neon pink** | `#ff5cc8` | Fills only: the active tab, the focus band, the selection |
| ![](https://placehold.co/18x18/36f9f6/36f9f6.png) | **Neon cyan** | `#36f9f6` | Fills only: the second color of the active tab and the focus band |
| ![](https://placehold.co/18x18/f01fa6/f01fa6.png) | **Stroke pink** | `#f01fa6` | The cursor |
| ![](https://placehold.co/18x18/c60083/c60083.png) | **Pink ink** | `#c60083` | Focus rings, the scrollbar thumb, accent labels, your own messages |
| ![](https://placehold.co/18x18/036e6d/036e6d.png) | **Teal ink** | `#036e6d` | Live state, links, tool titles |
| ![](https://placehold.co/18x18/2f45c4/2f45c4.png) | **Blue ink** | `#2f45c4` | omp data and highlights |
| ![](https://placehold.co/18x18/ad4500/ad4500.png) | **Sunset orange** | `#ad4500` | Inline code and keywords. A yellow ink dark enough to read on paper turns olive, so code takes the orange |
| ![](https://placehold.co/18x18/875e00/875e00.png) | **Gold** | `#875e00` | Warnings and waiting, as ANSI yellow does: an orange would look like the error red |
| ![](https://placehold.co/18x18/1a1426/1a1426.png) | **Night ink** | `#1a1426` | Text and chat headings |
| ![](https://placehold.co/18x18/3d3352/3d3352.png) | **Dusk** | `#3d3352` | The frame: tab bar, gutter, status line |
| ![](https://placehold.co/18x18/f6f3fa/f6f3fa.png) | **Lavender paper** | `#f6f3fa` | Terminal and pane background |

Text uses 4 levels of night ink, from `#1a1426` to `#605879`. The lowest level has 5.6:1 or more on the paper surfaces. The frame text uses 4 light levels, at 6:1 or more on the dusk. Tern's dim of unfocused panes would lower every contrast in them by about a third, so both themes turn that dim off: the frame color already shows focus.

## 🚀 Install

> [!NOTE]
> Run these steps in a Tern pane, so that `tern ctl` finds your window. The setup needs `jq`.

```sh
git clone https://github.com/matteoantoci/tern-night-drive.git
cd tern-night-drive
./setup.sh
```

`setup.sh` is safe to run more than once. It does 3 things:

1. 🔗 It links both theme files into Tern's themes folder, and selects Night Drive for the dark appearance and Night Drive Light for the light appearance. An edit in the repo reloads live.
2. 🪟 It sets the island layout and a 14 px terminal padding. If your widget bar is empty, it places the widgets of the old status line.
3. ▮ It sets a blinking block cursor in `settings.json`. Run `tern restart` once to see it.

<details>
<summary><b>Only the theme, no settings</b></summary>

```sh
ln -sf "$PWD/themes/night-drive.css" "$HOME/Library/Application Support/Tern/themes/night-drive.css"
ln -sf "$PWD/themes/night-drive-light.css" "$HOME/Library/Application Support/Tern/themes/night-drive-light.css"
tern ctl theme dark night-drive
tern ctl theme light night-drive-light
```

</details>

## 🧭 Design rules

<table>
<tr>
<td width="50%" valign="top">

**🎨 Color**

- Pink means focus or input. Nothing else.
- Cyan means live. It is also the second color of the focus marker: the frame, the tab line and the tab tint. Blue means data.
- Text and headings are white. Size and weight mark a heading.
- State colors (mint, yellow, red) are only for state.

</td>
<td width="50%" valign="top">

**🔤 Type**

- Mono for the frame and for machine text: the tab bar, the status line, the composer, the command palette, the file tree, tool calls, code, paths.
- Sans for content that you read: chat, menus, the agents panel.
- No italic for emphasis.

</td>
</tr>
<tr>
<td valign="top">

**🧱 Shape**

- Square corners on every element. Only a turning spinner stays round, because a turning square looks like a tumbling diamond.
- 2 px frames on every pane: muted at rest, pink and cyan on focus.
- One focus marker per pane. Tern's own 1 px focus line is hidden.

</td>
<td valign="top">

**🧩 Tokens first**

- Colors and corners come from Tern's tokens where a token exists.
- An element rule only where no token exists, with a comment that says why.
- No rule targets a plugin, so plugins look right with any theme.

</td>
</tr>
</table>

## 🔍 The command palette

<div align="center">
<img src="assets/palette.png" alt="The command palette in Night Drive: a flat dark panel with a pink and cyan frame over a dimmed window" width="100%">
</div>

The palette gets the same 2-color frame as the focused pane, and its text is mono. The palette and every dialog get a flat background and a 50 % scrim, after Omarchy's popups.

## 📸 Screenshots

The screenshots show demo content only. To render them again:

```sh
./assets/shoot.sh
```

The script opens a headless `tern serve` window for each theme, runs [`assets/screenshot.txt`](assets/screenshot.txt) and writes the PNG files to `assets/`: the dark shots, and the light shots with a `-light` suffix. Your own windows do not change.

## 🗂️ Repo layout

```text
tern-night-drive/
├── themes/
│   ├── night-drive.css        # the theme
│   └── night-drive-light.css  # the light theme
├── setup.sh               # links the theme and applies the window settings
├── scripts/
│   └── check-themes.sh    # fails when a theme's bare :root has no color-scheme
├── LICENSE                # MIT
├── assets/
│   ├── screenshot.txt     # the screenshot scenario
│   ├── demo-surface.jsonl # the demo agent turn with tool calls in the overview
│   ├── shoot.sh           # renders the screenshots offscreen
│   ├── important.pl       # makes a theme a CSS patch for shoot.sh
│   └── palette.sh         # prints the 16 ANSI colors
└── research/
    ├── omarchy.md         # what Omarchy and herdr-omarchy do, with sources
    └── retro-themes.md    # SynthWave '84 and other retro palettes
```

## 🙏 Credits

- 🌆 [SynthWave '84](https://github.com/robb0wen/synthwave-vscode) by Robb Owen: some ANSI and code colors come from it.
- 🧱 [Omarchy](https://github.com/omacom/omarchy) and [herdr-omarchy](https://github.com/shafiqimtiaz/herdr-omarchy): square tiles, flat tabs, focus frames.
- 🖥️ [Tern](https://docs.stencil.so/tern/) by Stencil: the terminal that this theme dresses.

## 📄 License

[MIT](LICENSE).

<div align="center">
<sub>Night Drive is for late-night code sessions. 🌙</sub>
</div>
