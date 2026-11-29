local formats = {
  "png", "jpg", "jpeg", "gif", "bmp", "webp", "tiff", "tif", "heic", "avif",
  "mp4", "mov", "avi", "mkv", "webm", "pdf", "icns",
}
local all_formats = {}
for _, ext in ipairs(formats) do
  all_formats[#all_formats + 1] = ext
  all_formats[#all_formats + 1] = ext:upper()
end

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
      math = { enabled = false },
    },
    bigfile = { enabled = true },
    dashboard = { enabled = false },
    explorer = { enabled = false },
    notifier = { enabled = false },
    picker = { enabled = true },
  },
}
