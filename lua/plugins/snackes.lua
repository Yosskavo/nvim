local formats = {
  "png", "jpg", "jpeg", "gif", "bmp", "webp", "tiff", "tif", "heic", "avif",
  "mp4", "mov", "avi", "mkv", "webm", "pdf", "icns",
}
local all_formats = {}
local function add_variants(ext, prefix, index)
  if index > #ext then
    all_formats[#all_formats + 1] = prefix
    return
  end
  local ch = ext:sub(index, index)
  add_variants(ext, prefix .. ch, index + 1)
  if ch:upper() ~= ch then add_variants(ext, prefix .. ch:upper(), index + 1) end
end
for _, ext in ipairs(formats) do add_variants(ext, "", 1) end

return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    image = {
      enabled = true,
      formats = all_formats,
      force = false,
      doc = {
        enabled = true,
        inline = true,
        float = true,
        max_width = 80,
        max_height = 30,
      },
      convert = { notify = true },
    },
    bigfile = { enabled = true },
    dashboard = { enabled = false },
    explorer = { enabled = false },
    notifier = { enabled = false },
    picker = { enabled = true, ui_select = false },
  },
}
