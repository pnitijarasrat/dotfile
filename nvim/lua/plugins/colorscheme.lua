-- Gruvbox Slate theme (docs/theme-spec-gruvbox-slate.md): colors/gruvbox-slate.lua,
-- which reads themes/gruvbox-slate.json. Neovim stays out of the Switch, so this is
-- its colorscheme whatever Theme is active (docs/adr/0015). colors/marigold.lua and
-- colors/vintage.lua stay selectable. LazyVim's bundled colorschemes are switched off.
return {
  { "LazyVim/LazyVim", opts = { colorscheme = "gruvbox-slate" } },
  { "folke/tokyonight.nvim", enabled = false },
  { "catppuccin/nvim", name = "catppuccin", enabled = false },
}
