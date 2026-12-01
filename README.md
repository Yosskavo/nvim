# Inverted-Nvim

A Lua-first Neovim configuration focused on:

- modern UI/UX
- C/C++ + Python workflows
- 42-school helpers (Norminette-oriented formatting/rules utilities)
- project/bootstrap tooling
- searchable, modular keymaps and command setup

## Requirements

- Neovim `0.12+`
- Nerd Font
- `git`
- `lazygit`
- `fd` (recommended)
- `ripgrep` (recommended)
- `clangd`

Optional but used by some workflows:

- `gcc`, `g++`
- `python3`, `flake8`
- `luac`, `luajit`
- `c_formatter_42`, `norminette`
- `make`

## Install

```bash
cd ~/.config
mv nvim nvim-backup   # optional

git clone https://github.com/Yosskavo/nvim.git
# or
git clone git@github.com:Yosskavo/nvim.git
```

Then open Neovim and allow lazy.nvim to install plugins.

## Quick Start

- [WhichKey categories and shortcuts](./docs/which-key.md)

- Leader key: `<Space>`
- Local leader: `\\`
- Find files: `<leader><leader>`
- Live grep: `<leader>fg`
- File explorer (Oil float): `-`
- LazyGit: `<leader>lg`
- Open dashboard: `<localleader>d` (default: `\\d`)
- AI agents: `<localleader>ai` (chat), `<localleader>as` (switch provider)
- Format: `<leader>cf`; check/run: `<localleader>sc`
- [Language and AI setup](./docs/languages-ai.md)
- [Debugging, testing, project tools and productivity](./docs/development-workflows.md)
- Project images: `<leader>fi`; open image: `:ImageOpen <path>`
- [Image viewer setup](./docs/images.md)
- Theme switcher: `<A-t>` (preview, Enter to save, cancel to restore)
- Apply and save directly: `:ThemeSet <name>`
- [Theme behavior and troubleshooting](./docs/themes.md)

## Main Features

- Modular core architecture (`lua/core`, `lua/core/key`, `lua/core/cmd`)
- LSP + Mason + nvim-cmp stack
- Telescope + fzf-native + live_grep_args
- Dashboard, bufferline, lualine, noice, notify
- Troubleshooting UI via Trouble and diagnostics floats
- Project and Makefile generators (`:NewProject`, `:GenMake`)
- Interactive repository clone helper (`:Clone`)

- Debugging, tests, tasks, sessions, focus mode and project settings: [Development workflow](./docs/workflow.md)

## Full Documentation

For complete documentation (all keymaps, commands, autocommands, plugin inventory, and architecture), read:

- [`docs/README.md`](./docs/README.md)
- [`docs/FULL_DOCUMENTATION.md`](./docs/FULL_DOCUMENTATION.md)

## Next Target

- [ ] A big update for UI 
- [ ] A integration for AI
- [x] A notify for up-coming updates

## Stability and project profiles

See [Stability and project profiles](./docs/stability.md) for safe mode, recovery, optional features, 42 mode, portable use and automated checks.
