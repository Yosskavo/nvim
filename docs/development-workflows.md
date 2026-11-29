# Development workflows

All optional development UI plugins load on command or keypress. Persistence starts when a real file is opened. Install external toolchains separately; Neovim plugins do not include compilers or debug adapters.

## Debugging

Use `:DevTools` to install available Mason packages, or install adapters in your user PATH. For native code, the debugger accepts an existing executable compiled with debug information (e.g. cc -g or c++ -g). It prefers lldb-dap/lldb-vscode, falling back to codelldb. Go uses Delve (dlv). Python uses debugpy-adapter, or a Python interpreter with debugpy installed; INVERTED_DEBUGPY can specify its path. Restart Neovim after installing adapters if needed. Zig, Odin and assembly can use native LLDB for compatible debug-info targets; full source-level support depends on the compiler and adapter.

- F5: start/continue; F9: breakpoint; F10/F11/F12: step over/into/out.
- Localleader+Db: breakpoint; +Du: toggle debugger UI; +Dx: terminate; +De: evaluate.
- The debugger does not build your executable. Build with Overseer or your own build system first.

## Testing and tasks

Neotest includes Python and Go adapters. Install pytest or your Python project's test runner and Go as appropriate. Localleader+tn runs the nearest test, +tf runs the current file, +tS toggles summary, +to opens output, +tx stops tests.

Use `:OverseerRun` (localleader+tr) to choose a task and `:OverseerToggle` (+tl) for the task list. Built-in templates cover Make and other supported build systems; additional templates cover CMake (configure build/ first), Go, Python, Zig and Odin. Tasks are launched explicitly; they are not executed when opening a repository.

## Navigation and Git

- Localleader+o: Aerial outline.
- Localleader+gd: Diffview working-tree changes; +gh: repository history; +gf: current file history.
- Localleader+ss: save a session; +sl: restore current project session; +sL: last session; +sS: select a saved session; +sx: stop saving.
- Localleader+z: focus mode.

## Project preferences

Run `:ProjectSettings` (localleader+ps) and create a JSON file such as:

```json
{
  "c_standard": "c17",
  "cpp_standard": "c++23",
  "nasm_format": "elf64"
}
```

The nearest .inverted.json applies to the standalone language runner and C/C++ checker. Unrecognized or invalid values are ignored; it cannot execute shell commands or arbitrary Lua. It overrides global runner defaults only for the active source file. Clangd still uses compile_commands.json or .clangd for actual project build flags. Commit this file deliberately if sharing it with teammates (the existing .gitignore ignores JSON files).

## Tools and personalization

- `:DevTools` (localleader+pt): choose language-specific Mason packages and confirm installation. Zig/ZLS and Odin/OLS versions must match; select/install compatible versions manually if necessary.
- `:InvertedHealth` (+ph): list development executables available on PATH. `:checkhealth` provides plugin-level diagnostics.
- `:InvertedProfile` (+pp): lazy.nvim startup/plugin profile.
- `:KeymapSettings` (+pk): search active keymaps or edit ignored personal Lua overrides, loaded at restart. Only edit your own trusted config.
- `:Disassemble path/to/binary`: inspect a compiled binary with llvm-objdump or objdump without executing it. The viewer is read-only and limited to regular files up to 20 MiB.
- Localleader+ip or `:PasteImage`: save a local clipboard image into assets/ next to the current document and insert a relative reference. Clipboard tools and ImageMagick may be needed. URL downloads are disabled in the default configuration.

## Local backups

Run `:ConfigBackup` (localleader+pb) or `:InvertedBackup`. A backup is also made before `:InvertedUpdate`; the update is cancelled if the backup fails. Updates use git pull --ff-only.

Snapshots are created in stdpath("state")/inverted/backups, each in a private directory. config.tar contains the committed HEAD; local.patch contains staged and unstaged changes to tracked files; the ignored personal keymap override is copied separately if present. Other untracked/ignored files, plugins, credentials and data directories are not included. Backups stay local, are not automatically uploaded, and are not automatically pruned. Restore into a separate directory first, inspect the patch, then apply it deliberately. Never blindly overwrite a live configuration.

## Verification

Run `:Lazy sync`, `:checkhealth`, `:InvertedHealth` and `:messages`. Use an isolated NVIM_APPNAME profile to test debugger adapters, test runners, tasks, image clipboard tools and session restoration before merging. Full live plugin integration requires Neovim and the relevant external programs.
