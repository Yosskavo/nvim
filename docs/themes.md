# Themes

Theme specs are in `lua/theme/*.lua`.

## Included themes

- `yosskavo/shekai.nvim` (Custom dark transparent)
- `folke/tokyonight.nvim` (`tokyonight`, `tokyonight-night`, `tokyonight-storm`, `tokyonight-moon`, `tokyonight-day`)
- `EdenEast/nightfox.nvim` (`nightfox`, `nordfox`, `duskfox`, `terafox`, `carbonfox`, `dawnfox`, `dayfox`)
- `rebelot/kanagawa.nvim` (`kanagawa`, `kanagawa-wave`, `kanagawa-dragon`, `kanagawa-lotus`)
- `rose-pine/neovim` (`rose-pine`, `rose-pine-main`, `rose-pine-moon`, `rose-pine-dawn`)
- `sainnhe/gruvbox-material` (`gruvbox-material`)
- `catppuccin/nvim` (`catppuccin`, `catppuccin-mocha`, `catppuccin-macchiato`, `catppuccin-frappe`, `catppuccin-latte`)
- `scottmckendry/cyberdream.nvim` (`cyberdream`, `cyberdream-light`, `cyberdream-muted`)
- `Mofiqul/dracula.nvim` (`dracula`, `dracula-soft`)
- `nyoom-engineering/oxocarbon.nvim` (`oxocarbon`)
- `neanias/everforest-nvim` (`everforest`)
- `navarasu/onedark.nvim` / `olimorris/onedarkpro.nvim` (`onedark`, `onedark_dark`, `onedark_vivid`, `onelight`)

- `kepano/flexoki-neovim` (`flexoki-dark`, `flexoki-light`)

## Using the theme picker

Press `Alt+t` in normal mode or run `:Switcheroo`. The existing command name is retained for compatibility, but the picker is now implemented directly with Telescope.

- Move through the results to preview installed themes without saving them.
- Press Enter to apply and save a theme.
- Press Ctrl+C or close the picker to cancel and restore the theme active when it opened. Escape in normal mode also cancels.
- Run `:ThemeSet tokyonight` to apply and save a theme without opening the picker.
- Plain `:colorscheme tokyonight` changes the current session only.

## Startup and persistence

After lazy.nvim initializes the plugins, `core.theme.setup()` reads the saved theme and applies it. The preference is stored as a single theme name in:

```lua
vim.fn.stdpath("data") .. "/Switcheroo/SelectedTheme"
```

The legacy Switcheroo location is preserved so existing selections are migrated automatically without copying files. Missing, empty, invalid or unavailable themes fall back to Shekai; if Shekai is unavailable, Neovim's default is used. An invalid or unavailable saved preference is not overwritten automatically.

A selection is saved only after it loads successfully. The manager writes a temporary file beside the preference and renames it into place. A failed application or write restores the previous active theme and reports a warning. Picker cancellation never writes a preference. No configuration source file is modified by theme selection.

## Troubleshooting

Check the active theme and preference path:

```vim
:echo g:colors_name
:lua print(vim.fn.stdpath("data") .. "/Switcheroo/SelectedTheme")
:messages
```

If the theme resets, use `:ThemeSet <name>` and check for write or load warnings. Ensure the data directory is writable and the desired theme is installed. Different `NVIM_APPNAME` values or XDG data directories have separate preferences.

To reset the preference, close other Neovim instances, remove the SelectedTheme file at the path printed above, then restart. Shekai will be selected by default.

## Regression tests

From the repository root, run:

```sh
lua tests/theme_spec.lua
# Or with Neovim:
nvim --headless -u NONE -l tests/theme_spec.lua
```

These tests use a mocked Neovim API to exercise fallback, persistence, write failures, preview cancellation and successful confirmation. For integration testing, use an isolated Neovim profile, install plugins, select a theme, cancel a preview, restart and verify the chosen theme.

## Plugin updates

`:InvertedUpdate` pulls configuration changes only. Plugin upgrades are explicit with `:Lazy update`. Use `:Lazy restore` to restore versions from a lockfile when available. The repository now permits tracking `lazy-lock.json`; generate and commit it from a clean, tested installation.
