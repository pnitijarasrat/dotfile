# Neovim shows the Gruvbox Slate theme

Supersedes ADR 0014's "Neovim always shows Marigold"; Neovim still stays out of the **Switch**.

A third **Theme**, the **Gruvbox Slate theme**, joins: Gruvbox's accents and cream text on a cool blue-grey slate, Gruvbox orange as the accent, in Marigold's shape. Neovim now shows it, whatever Theme is active. As with Marigold, every value Neovim needs is in the **Theme source file**, so `nvim/colors/gruvbox-slate.lua` reads its roles from `themes/gruvbox-slate.json` when it loads, and LazyVim's default colorscheme is now `gruvbox-slate`.

The highlight groups Marigold's colorscheme built from roles move into one loader, `nvim/lua/theme_colors.lua`, which takes a Theme id; `colors/marigold.lua` and `colors/gruvbox-slate.lua` are each one call to it. A window paints no background only while its own Theme is the active one, as that's when Ghostty's translucent window behind it is the same Theme's.

## Considered options

- **Join the Switch**: still not done, for ADR 0007's reasons.
- **A second copy of `colors/marigold.lua`**: rejected. Two copies of the same few hundred highlight groups would drift.

## Consequences

- `nvim/colors/marigold.lua` and `nvim/colors/vintage.lua` stay selectable with `:colorscheme`.
- `nvim/tests/theme_colors_test.lua` (was `marigold_test.lua`) runs every check once per Theme, reading expected values from each source file, and checks that LazyVim's default is `gruvbox-slate`.
- Under Marigold or Vintage, Neovim paints its own slate background over Ghostty's window.
