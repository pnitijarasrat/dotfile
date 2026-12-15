# Theme spec: Gruvbox Slate theme

The locked **Theme spec** for the **Gruvbox Slate theme**, the third **Theme**: Gruvbox's accents and cream text on a cool blue-grey slate, with Gruvbox orange as the accent. It takes the **Marigold theme**'s shape whole: the same **Theme rules**, bar, borders and per-tool designs, in its own colors. It has no **Display**. Vocabulary follows `CONTEXT.md`.

Role names and what each role is for are the Vintage theme's (`docs/theme-spec.md`). How each role is used, and what each tool does beyond colors, is Marigold's (`docs/theme-spec-marigold.md`): read "Gruvbox orange" for "marigold" there. This file says only where Gruvbox Slate differs.

Sources: Neovim's colorscheme `docs/adr/0015-neovim-shows-gruvbox-slate.md`.

## Values

Every role's hex value lives in the **Theme source file**, `themes/gruvbox-slate.json`, with the same palettes and roles as `themes/marigold.json`. Take values from the source file, not this spec.

The slate is a cool blue-grey family, each step a little lighter: `frame_dark_shadow`, `frame_shadow` and `frame_desktop` deepest, then `work_bg` (also `frame_window`), `work_cursorline`, `work_grid`, `frame_face`, `frame_light` (also `frame_tooltip`) and `frame_highlight` (also `work_popup_border`). `work_selection` is a lighter slate, so token colors still read on it.

Everything warm comes from Gruvbox's dark palette:

| Roles | From Gruvbox |
|---|---|
| `work_fg`, `frame_text`, `frame_title_text`, `frame_desktop_text` | fg1 cream |
| `ansi_15` | fg0, brighter than `work_fg` |
| `frame_selection`, `work_cursor`, `syntax_constant`, `frame_data_orange` | bright orange, the accent |
| `ansi_1`–`ansi_7` | the neutral colors (red, green, yellow, blue, purple, aqua, fg4), except `ansi_1` |
| `ansi_9`–`ansi_14` | the bright colors |
| `syntax_comment` | gray |
| `syntax_keyword`, `syntax_error` | bright red |
| `syntax_string` | bright green |
| `syntax_number` | bright purple |
| `syntax_function` | bright aqua |
| `syntax_type`, `syntax_warning` | bright yellow |
| `syntax_operator` | fg4 |
| `frame_data_*` | the bright colors, which read on `frame_face` |

`ansi_0`, `ansi_8`, `work_line_number`, `frame_gray_text` and `frame_title_inactive_text` are slate greys, not Gruvbox's warm ones. `frame_selection_text` and `work_cursor_text` are `work_bg`: slate on orange, 6.1:1.

## macOS

From the source file's `macos`: `appearance` `dark`, `accent` `orange`, `highlight` `orange`. macOS's orange is the nearest preset to Gruvbox orange, not an exact match.

## Theme rules

Marigold's: `opacity` 0.85, `blur` 20, `radius` 10, `icons` true, shadows on. The bar's `opacity`, `blur`, height and fonts, and the borders' width and roles, are Marigold's too.

## Per tool

As Marigold's [Per tool](theme-spec-marigold.md#per-tool), in Gruvbox Slate's colors. Where Marigold's design lives in a file named for Marigold, Gruvbox Slate links to it rather than copying it:

| Tool | Under Gruvbox Slate |
|---|---|
| **Ghostty**, **VSCode**, **Chrome**, **Starship**, **JankyBorders** | generated from `themes/gruvbox-slate.json` by `themes/generate.mjs`, as Marigold's |
| **SketchyBar** | Marigold's floating bar: `sketchybar/layouts/gruvbox-slate.sh` links to `layouts/marigold.sh`, and `plugins/gruvbox-slate` to `plugins/marigold`, whose plugins read only roles. Its palette is `sketchybar/themes/gruvbox-slate.sh` |
| **Neovim** | out of the Switch, but shows Gruvbox Slate under every Theme (`docs/adr/0015-neovim-shows-gruvbox-slate.md`): `nvim/colors/gruvbox-slate.lua`, through the loader Marigold shares, `nvim/lua/theme_colors.lua`. Its windows paint no background only while Gruvbox Slate is active |
| **Spotify**, **Raycast**, **Claude Code** (Event Viewer), **Deepvue** | stay Vintage, as under Marigold |

## Manual checklist

Marigold's checklist, run with `theme gruvbox-slate`: everything dark is slate, the accent and the active window's ring are Gruvbox orange, and macOS's accent and highlight are Orange.

## Deviations

| Tool | Departure | Why |
|---|---|---|
| **All** | `ansi_1` is a lifted red, not Gruvbox's neutral red (`themes/gruvbox-slate.json`) | Gruvbox's neutral red is 2.8:1 on the slate; error text in the terminal needs more. The lifted red is 3.6:1 |
