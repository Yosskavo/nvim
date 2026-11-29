# Image viewer

Inverted-Nvim uses the existing Snacks.nvim image renderer and a dedicated media-only picker. Telescope remains the normal file finder, and Oil remains the default file explorer.

## Commands

- `Space fi` or `:Images`: browse local project images and PDFs with preview.
- `:ImageOpen path/to/image.png`: open an image in Neovim. Without a path, opens the image picker.
- `:edit path/to/image.png`: the existing Snacks image handler also supports normal file opening.
- `\\ih` or `:ImageHover`: preview an image reference under the cursor in a supported document.
- `\\io` or `:ImageExternal`: open the current media file in the system viewer. `:ImageExternal path/to/image.png` works from another buffer.

Markdown and other supported document types can show inline images when the corresponding Tree-sitter parser and terminal capabilities are available. Remote document image references may be downloaded by Snacks.

## Requirements

Use a terminal supporting the Kitty graphics protocol, such as Kitty or Ghostty. WezTerm has limited support (floating previews instead of inline rendering). Under tmux, passthrough must work. Zellij is unsupported by the upstream renderer. On unsupported terminals, use the explicit external viewer command; image pixels cannot be drawn in a plain text terminal. A graphical desktop and a registered viewer are required for external opening.

PNG can work without ImageMagick. Other formats generally need ImageMagick (`magick` or `convert`); PDF conversion additionally needs Ghostscript and may be restricted by ImageMagick policy. Video and GIF rendering does not promise animated playback.

The picker searches common raster formats and PDFs using fd, ripgrep or find. It does not install external dependencies or overwrite image files. SVG is not included in the standalone format list. Lowercase and uppercase extension variants are configured.

Run `:checkhealth snacks` to diagnose terminal and converter support.

See [upstream image documentation](https://github.com/folke/snacks.nvim/blob/main/docs/image.md).
