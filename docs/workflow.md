# Development workflow

See [WhichKey categories and shortcuts](which-key.md) for the current menu; legacy shortcuts remain available.

All of these features are optional at runtime. Install external tools for the languages you use; the configuration does not install system packages with sudo.

## Debugging

Install an adapter with :Mason (codelldb, delve, debugpy) or use a compatible system lldb-dap, dlv, or debugpy-adapter. For Python you can set INVERTED_DEBUGPY to a Python executable in a dedicated debugpy environment. Compile native programs with debug symbols (e.g. cc -g main.c -o main) before launching. C/C++, Zig, Odin and assembly share the native executable launch configuration; source stepping and symbol support depend on compiler/debugger compatibility.

| Key | Action |
|---|---|
| F5 | Start/continue |
| F9 or localleader Db | Toggle breakpoint |
| F10 / F11 / F12 | Step over / into / out |
| localleader Du | Debug panels |
| localleader De | Evaluate expression |
| localleader Dx | Terminate |

## Tests and tasks

Neotest supports Python, Go and Lua Plenary tests through separate adapters. Use localleader tn for nearest test, tf for file, tS for summary, to for output and tx to stop. Python requires pytest or a compatible test runner; Go requires Go. Lua requires a Plenary-style test suite.

Overseer provides build and test task selection via localleader Tr and task list via localleader Tl. Built-in project tasks include Make where detected, CMake, Go tests, Python pytest, Zig builds/tests and Odin checking. For other tools use :OverseerRunCmd. Verify the selected task and working directory before execution.

## Navigation, Git, and sessions

- Space co: Aerial code outline.
- localleader gd / gh / gf: Diffview changes, project history and file history.
- localleader ss / sl / sL / sS: save, restore project, restore last, choose session.
- localleader sx: disable session saving for this session.
- Space uz: Zen focus mode.
- localleader ip: paste clipboard image into a document with img-clip. Linux requires xclip or wl-clipboard depending on the display server; images are saved as local files under assets.

## Project settings

Run :ProjectSettings to open or create .inverted.json at the detected root. Supported settings are data only, never executed as Lua:

```json
{
  "auto_root": true,
  "autosave": true,
  "cpp_standard": "c++20",
  "c_standard": "c17",
  "nasm_format": "elf64"
}
```

A project can opt out of global autosave or automatic root changes. The standalone runner uses supported project standards when specified. Use actual compile commands for complex native projects.

## Editor settings and maintenance

- :InvertedSettings (Space uS): preference menu.
- :KeymapSettings: search existing mappings or edit personal Lua overrides. Restart to apply. The override file is gitignored and local to your configuration.
- :InvertedHealth (Space uH): local tool availability dashboard; absence of optional tools is not a configuration failure.
- :InvertedTools (Space uT): open Mason to manage language tools.
- :InvertedProfile (Space uP): Lazy plugin profiling.
- :Disassemble path/to/binary: inspect disassembly via llvm-objdump or objdump without executing the binary.
- :InvertedBackup: archive the committed configuration revision under stdpath("state")/config-backups.
- :InvertedUpdate: create the same archive, then pull fast-forward only; abort the update if the archive fails. This is not a backup of uncommitted edits, untracked files, or local credentials. Keep those separately.

Use :checkhealth and :messages to diagnose plugins. Interactive features and debug adapter compatibility must be verified on your actual Neovim installation.
