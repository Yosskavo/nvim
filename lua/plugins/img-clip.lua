return {
  "HakonHarnes/img-clip.nvim",
  cmd = "PasteImage",
  keys = { { "<localleader>ip", "<cmd>PasteImage<CR>", desc = "Paste local image into document" } },
  opts = {
    default = {
      dir_path = "assets",
      relative_to_current_file = true,
      use_absolute_path = false,
      embed_image_as_base64 = false,
      download_images = false,
      prompt_for_file_name = true,
    },
  },
}
