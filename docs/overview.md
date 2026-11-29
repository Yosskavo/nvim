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

## Automatic keymap and command loading

`core.loader.load(namespace)` discovers Lua files directly inside the matching directory under `stdpath("config")/lua`, sorts module names alphabetically, and requires each module once through Lua's normal require cache. The existing entrypoints call it for `core.key` and `core.cmd`.

To add a keymap, create a file such as `lua/core/key/example.lua`:

```lua
vim.keymap.set("n", "<leader>ex", "<cmd>Example<CR>", { desc = "Example command" })
```

To add a command, create `lua/core/cmd/example.lua`:

```lua
vim.api.nvim_create_user_command("Example", function()
    vim.notify("Hello from Inverted-Nvim")
end, {})
```

Restart Neovim; no central require list needs editing. Files register their own mappings, commands or autocommands at module scope. If a module needs another module to run first, explicitly require it within that module. Non-Lua files, hidden files, symlinks and subdirectories are ignored; names should contain letters, numbers, underscores or hyphens. Module errors are reported together after loading, without preventing the other modules from being attempted. Check `:messages` if a module fails. The loader does not hot-reload existing modules.

Run the isolated regression tests from the repository root with `lua tests/loader_spec.lua` or `nvim --headless -u NONE -l tests/loader_spec.lua`.
