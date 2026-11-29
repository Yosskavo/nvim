# WhichKey categories

Press Space for everyday editor operations and backslash for development workflows. The menu uses WhichKey v3, with a rounded responsive modern popup and colored Nerd Font icons. Install a Nerd Font in your terminal for correct glyphs. Mappings use their real descriptions instead of a manually duplicated action list.

## Space — editor

| Key | Group | Main actions |
|---|---|---|
| b | Buffers | close others, sort tabs/extension/directory |
| c | Code | definitions, declarations, implementations, references, formatting, header/source, outline |
| d | Documentation | generate docs, C++ reference, contextual manual |
| f | Files & Search | files, buffers, grep, images, projects, spelling |
| g | Peek Navigation | Glance previews |
| h | Harpoon | menu, next, previous |
| m | Make | targets, run, terminal |
| n | Notifications | jump to notification, clear |
| r | Refactor | rename symbol (LSP buffer) |
| s | Splits | horizontal/vertical |
| t | Terminals | horizontal, vertical, tab |
| u | Editor & Settings | theme-related toggles, settings, health, tools, profiler, update, focus, dashboard |
| w | Workspace | add/remove/list LSP folders |
| x | Diagnostics | Trouble, symbols, quickfix, errors |

Space Space still opens Telescope and Space a adds to Harpoon. Space 1–4 select Harpoon slots.

## Backslash — development

| Key | Group | Main actions |
|---|---|---|
| a | AI Agents | chat, provider, context, sessions |
| D | Debug & Memory | breakpoint, UI, evaluate, terminate, Valgrind |
| f | 42 School | Norminette rules/check, formatter, header |
| g | Git | LazyGit, diff, history |
| i | Images | hover, external viewer, clipboard paste |
| p | Projects | create, Makefile generator, clone |
| r | Run & Check | check and run source |
| s | Sessions | save, restore, select, stop saving |
| t | Tests | nearest, file, summary, output, stop |
| T | Tasks & Builds | Overseer run/list |
| y | Typing Practice | Typr, statistics |

## Preferred shortcut migrations

Old shortcuts remain functional. When both mappings are available, WhichKey hides the old shortcut and shows the new one. If a personal mapping already occupies the preferred shortcut, the loader leaves it untouched and keeps the original visible.

| Old | Preferred |
|---|---|
| Space hn / hc | backslash fr / fc |
| Space lg | backslash gl |
| Space lv | backslash Dv |
| Space wn | Space nj |
| Space tp / ti | Space ut / ui |
| backslash sw | Space fs |
| backslash tr / tl | backslash Tr / Tl |
| backslash tt / ts | backslash yt / ys |
| backslash sc | backslash rr |
| backslash cp / cm / cc | backslash pp / pm / pc |
| backslash cu | Space uu |
| backslash z | Space uz |
| backslash o | Space co |
| backslash m | Space dw |
| Space cm / cM | Space dc / dC |
| backslash e | Space xe |
| backslash d | Space ud |

Debug mappings use uppercase D (the existing branch uses uppercase D to avoid the dashboard mapping).

## Extending

Add a mapping with a useful `desc` in lua/core/key or a plugin's lazy keys spec. WhichKey discovers it automatically. Define a new group in lua/config/which-key.lua only when adding a new prefix. The compatibility aliases are centralized in lua/core/key_categories.lua.

Run `:checkhealth which-key` to inspect runtime conflicts. `:WhichKey <Space>` opens the Space menu explicitly. The unit test can be run from the repository root with `lua tests/which_key_spec.lua` or `nvim --headless -u NONE -l tests/which_key_spec.lua`.
