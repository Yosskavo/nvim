# Setup & Requirements

## Requirements

- Neovim `0.11+`
- Nerd Font (v3+)
- `git`
- `lazygit`
- `yazi`
- `fd` & `ripgrep`
- `clangd` (system package)
- `gcc`, `g++`, `make`

Optional language & dev tools:

- `valgrind` (Memory leak checking via `:Valgrind` / `<leader>lv`)
- `c_formatter_42` (`pipx install c_formatter_42`)
- `norminette` (`pipx install norminette`)
- `go` / `gopls` (Go development)
- `ols` / `odin` (Odin development)
- `docker` / `docker-compose` (DevOps)
- `terraform` / `tofu` (Infrastructure as Code)
- `python3`, `flake8`

## Install

```bash
cd ~/.config
mv nvim nvim-backup   # optional
git clone https://github.com/Yosskavo/nvim.git
# or
git clone git@github.com:Yosskavo/nvim.git
```

Open Neovim and let lazy.nvim install plugins.

## Core defaults (from `lua/core/option.lua`)

- true color, line numbers + relative numbers
- system clipboard (`unnamedplus`)
- tab settings: `tabstop=4`, `shiftwidth=4`, no `expandtab`
- spell enabled (`en_us`)
- `mapleader = <Space>`, `maplocalleader = \\`
- swapfile disabled, persistent undo enabled
- global statusline (`laststatus=3`)
- semantic tokens disabled globally

## Compatibility and troubleshooting

This configuration targets Neovim 0.12 and the modern nvim-treesitter main branch and Mason LSP API. For automatic parser installation, install tree-sitter-cli (0.26.1+), curl, tar and a C compiler. Missing tools are reported without deliberately disabling already installed parsers. Run `:checkhealth`, `:MasonLog` and `:messages` to diagnose failures.

- `:LspTogglePersistent` changes the saved autostart preference. Restart to fully apply the Mason automatic-enable policy.
- `:Man` uses native Neovim behavior; `:FloatMan` requests the optional floating view.
- `:Valgrind ./binary` runs a compiled executable. With no argument, only executable `./out` or `./a.out` is selected. Compile your project first.
- The syntax runner saves the current source before checking it and uses a temporary executable for C/C++ rather than overwriting a project file.
- Configuration updates do not automatically upgrade plugins. Test plugin upgrades separately and commit a verified lazy-lock.json.

For a clean integration test, install into a separate NVIM_APPNAME profile and verify startup, theme restart persistence, dashboard actions, language-server attachment, parser installation, and compiler/Valgrind commands. The standalone theme regression suite does not replace these tests.
