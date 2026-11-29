# Overview

This is a modular Lua Neovim configuration.

## Entrypoint

- `init.lua`

It loads:

- `lua/core/option.lua`
- `lua/core/lazy.lua`
- `lua/core/keymaps.lua`
- `lua/core/syntax.lua`
- `lua/core/autocmd.lua`

## Structure

- `lua/core/*`: core behavior
- `lua/core/key/*`: keymaps by feature
- `lua/core/cmd/*`: custom command/autocmd modules
- `lua/config/*`: plugin setup functions
- `lua/plugins/*`: plugin specs
- `lua/theme/*`: theme specs
- `lua/usr/*`: helper popups/tools

## Plugin loading

From `lua/core/lazy.lua`:

- bootstraps `folke/lazy.nvim`
- imports plugin specs from `lua/plugins` and `lua/theme`
- `core.theme` restores the saved theme after lazy.nvim setup; Shekai is the fallback
- the theme picker loads Telescope on demand; see [Themes](themes.md)
- custom plugins default to `lazy = false`
