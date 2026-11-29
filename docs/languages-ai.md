# AI agents and language development

## AI: Agentic.nvim

Agentic.nvim is an optional, lazy-loaded Agent Client Protocol (ACP) client. It does not install agent CLIs, log in, or embed credentials. OpenCode is the default; set INVERTED_AI_PROVIDER to change it, e.g.:

```sh
INVERTED_AI_PROVIDER=codex-acp nvim
```

Supported built-in provider IDs include opencode-acp, codex-acp, claude-agent-acp, gemini-acp, cursor-acp, and copilot-acp. Install and authenticate the corresponding CLI and ACP adapter following [Agentic's provider requirements](https://github.com/carlos-algms/agentic.nvim#requirements). No sudo is needed if your binaries are installed in a writable user directory on PATH. Install only the providers you want; no credentials belong in this repository.

Local leader defaults to backslash. Use localleader+ai to toggle chat without automatically attaching the current file, +as to switch provider, +an for a new session, +ac to attach file/selection, +ad for diagnostics, +ar to restore, +ax to stop generation. Separate Neovim tabs can host independent sessions. Review tool approvals and avoid sending secrets to agents.

## Language support

| Language | LSP | Formatting | Check/run |
|---|---|---|---|
| C | clangd | clang-format | cc, C17 |
| C++ | clangd | clang-format | c++, C++20 |
| Go | gopls | goimports or gofmt | go vet / go run |
| Python | pyright | Ruff or Black | Python syntax compile / run |
| Lua | lua_ls | StyLua | luac or LuaJIT / Lua |
| Zig | zls | zig fmt | zig ast-check / zig run |
| Odin | ols | odinfmt | odin check / run package |
| Assembly | asm_lsp | manual, dialect-specific | NASM or compiler driver |

The relevant Tree-sitter parsers are requested at startup when installation prerequisites are present. The C, C++, Go, Python, Lua, Zig, Odin, asm, nasm and CMake parsers are included. Syntax coverage depends on the upstream parser/query and LSP versions.

### Install tools

Use :Mason and :MasonLog to inspect available and installed packages. Missing Lua LS, Go and Python servers are bootstrapped when the necessary tools are detected; gopls needs Go and Pyright installation needs Node.js/npm. System or Mason binaries already on PATH are used. For a manual setup, try:

```vim
:MasonInstall lua-language-server gopls pyright clangd asm-lsp
:MasonInstall stylua clang-format ruff
```

Go, Python, Lua, Zig, Odin, NASM, and the C/C++ compiler/linker are external toolchains, not provided by the LSP. Install matching versions of ZLS and Zig, and matching OLS and Odin, following their official instructions. Add their directories to PATH before launching Neovim. You can use system Go formatters, Python virtual environments, and installed formatters without using Mason. Run :checkhealth, :LspInfo (or :checkhealth vim.lsp), :ConformInfo and :messages for diagnostics.

### Commands

- Space+cf: explicitly format the current file or selection; falls back to supported LSP formatting. No formatting on save is forced, preserving the existing 42 Norm formatter.
- :LanguageCheck: check the saved source without running.
- :LanguageRun (localleader+sc): check and run where applicable. Headers and assembly are check-only.
- Go module/workspace files run the package in the source directory; standalone Go checks/runs the file.
- Zig checks syntax with ast-check; zig run then builds and executes. Odin checks and runs the source directory as a package.
- Python syntax checking avoids writing bytecode files; Lua uses luac or LuaJIT.
- .asm/.nasm default to NASM; .s/.S to GNU-style assembly via the compiler driver. The NASM default format is Linux ELF64, configurable below. No generic automatic linking is attempted because architectures, entry points, and ABIs differ.

### Modern C and C++ (including 42 projects)

The simple standalone runner defaults to C17 and C++20. Change the standard or compiler before invoking it:

```lua
vim.g.inverted_c_standard = "c17"
vim.g.inverted_cpp_standard = "c++23"
vim.g.inverted_c_compiler = "clang"
vim.g.inverted_cpp_compiler = "clang++"
vim.g.inverted_nasm_format = "elf64"
```

Set inverted_cpp_standard to c++98 when checking a 42 CPP exercise. NewProject and GenMake provide a separate C++98 (42) option; ordinary C++ uses C++20 and C uses C17. Modern compiler support depends on your installed compiler.

The standalone runner is not a replacement for a project build. For multi-file projects, C++20 modules, CMake, custom include paths, or linked libraries, use Make/CMake and generate compile_commands.json so clangd follows the real flags. For CMake, for example:

```sh
cmake -S . -B build -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
cmake --build build
```

Use your existing :Valgrind ./binary for memory checks after compiling with debug symbols. Native debugging and architecture-specific assembly linking remain separate tools.

## Tests

From the repository root, run lua tests/runner_spec.lua or nvim --headless -u NONE -l tests/runner_spec.lua. These verify command plans and standards, not installed LSP/agent functionality. Real provider login, parser compilation, and interactive editing require a live Neovim installation.
