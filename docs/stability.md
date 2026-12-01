# Stability and project profiles

## Recovery and optional features

- `INVERTED_SAFE_MODE=1 nvim` skips all third-party plugins and normal plugin-dependent commands. Use :InvertedRecovery to see captured startup errors/timings, or :InvertedConfig to edit init.lua. A thrown plugin bootstrap error also selects this recovery path. Errors caught internally by Lazy or other plugins may only appear in :messages or :checkhealth.
- `INVERTED_LOW_RESOURCE=1 nvim` disables animation and Discord presence specs and background configuration update checks. It is not a measured memory optimization.
- `INVERTED_OFFLINE=1 nvim` skips missing-plugin installation, automatic Mason and Tree-sitter installs, and background Git fetch; it does not guarantee that every plugin will avoid network access.
- :InvertedFeatures toggles optional feature groups for the next restart. Disabled plugins may remain installed. Do not expect their commands to work while disabled.
- :InvertedKeyAudit reports active buffer-local mappings that shadow global mappings. It cannot recover previously overwritten global mappings; use :checkhealth which-key for additional diagnostics.
- :InvertedBackup creates a local backup of the committed config and a patch of tracked changes. :InvertedRollback exports an earlier committed archive to a separate recovery directory; it never replaces your active config. Review the saved patch and any personal overrides before restoring manually.

## Project workflow

Use :ProjectOverview to inspect detected tools, project root, language servers, diagnostics, and available tasks. :ProjectBuild offers explicit build/test actions when both a project marker and its executable are present. It does not run project code automatically. Use :ProjectBookmark, :ProjectBookmarks and :ProjectBookmarkRemove to save and browse project directories.

:Mode42 on/off sets mode42 in the current project's .inverted.json, with confirmation. The standalone runner uses C++98 when enabled, leaving other projects unchanged. The project overview includes 42 C tools. Existing 42 mappings remain available; this mode does not automatically insert headers, format files, infer subject-specific forbidden functions or grade projects.

## Portable mode

```sh
sh scripts/portable.sh
INVERTED_SAFE_MODE=1 sh scripts/portable.sh
INVERTED_LOW_RESOURCE=1 sh scripts/portable.sh
```

The launcher uses the repository as the configuration directory and stores data, state and cache in .portable (ignored by Git), or INVERTED_PORTABLE_HOME. Set INVERTED_NVIM to a compatible executable if it is not on PATH. No sudo or symlinks are used by the launcher itself; plugins and toolchains may still require a filesystem supporting executable permissions and symlinks, and a compatible Neovim installation.

## Testing

```sh
sh scripts/check.sh
```

The script checks Lua syntax, runs each standalone regression suite in a separate process and performs an isolated safe-mode startup. The GitHub Actions workflow runs these checks on pushes and PRs using Neovim nightly. The workflow also checks automatic recovery when Lazy is absent in offline mode, and runs a real clangd cross-file definition and tag-stack return test using Neovim's built-in LSP client. It does not install third-party Neovim plugins, validate other language servers, benchmark memory, or verify graphical interfaces. Locally, clangd is optional unless INVERTED_REQUIRE_CLANGD=1 is set. Full plugin integration and a tested lockfile remain separate requirements.

## Shortcuts

- Space uR / uF / uK: recovery, optional features, keymap audit.
- Space uB / uO: backup, export recovery archive.
- Backslash po / pb / pS: project overview, build, settings.
- Backslash pa / pl: bookmark, browse bookmarks.
- Backslash f4: 42 profile.

Project settings now share a validated parser. Only supported compiler standards, NASM formats and boolean options are applied. Unknown keys remain untouched in the settings file; malformed or oversized files are not used or overwritten by Mode42.
