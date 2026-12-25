local formats = { "png", "jpg", "jpeg", "gif", "bmp", "webp", "tiff", "tif", "heic", "avif", "icns", "pdf" }
local function warn(message)
  vim.notify(message, vim.log.levels.WARN, { title = "Image viewer" })
end

local function media_path(arg)
  local name = arg ~= "" and arg or vim.api.nvim_buf_get_name(0)
  if name == "" then warn("Choose an image file first"); return end
  local path = vim.fn.fnamemodify(name, ":p")
  if vim.fn.filereadable(path) ~= 1 then warn("File is not readable: " .. path); return end
  local ext = vim.fn.fnamemodify(path, ":e"):lower()
  if not vim.tbl_contains(formats, ext) then warn("Unsupported media extension: " .. ext); return end
  return path
end

local function open_external(path)
  local _, err = vim.ui.open(path)
  if err then warn(tostring(err)) end
end

local function picker()
  local opts = { title = "Project images", cwd = vim.fn.getcwd(), hidden = false }
  if vim.fn.executable("fd") == 1 or vim.fn.executable("fdfind") == 1 then
    opts.ft = formats
  elseif vim.fn.executable("rg") == 1 then
    opts.cmd = "rg"
    opts.args = {}
    for _, ext in ipairs(formats) do
      vim.list_extend(opts.args, { "--iglob", "*." .. ext })
    end
  elseif vim.fn.executable("find") == 1 then
    opts.cmd = "find"
    opts.args = { "(" }
    for i, ext in ipairs(formats) do
      if i > 1 then opts.args[#opts.args + 1] = "-o" end
      vim.list_extend(opts.args, { "-iname", "*." .. ext })
    end
    opts.args[#opts.args + 1] = ")"
  else
    warn("Install fd, ripgrep or find to browse project images")
    return
  end
  if vim.g.neovide then
    opts.confirm = function(picker, item)
      if not item then return end
      local path = require("snacks.picker.util").path(item)
      if not path then return end
      picker:close()
      open_external(path)
    end
  end
  require("snacks").picker.files(opts)
end

vim.api.nvim_create_user_command("Images", picker, { desc = "Find project images" })
vim.api.nvim_create_user_command("ImageOpen", function(opts)
  if opts.args == "" then picker(); return end
  local path = media_path(opts.args)
  if not path then return end
  if vim.g.neovide then
    open_external(path)
    return
  end
  -- Snacks renders the image through the terminal's graphics protocol.
  local ok, err = pcall(vim.cmd.edit, vim.fn.fnameescape(path))
  if not ok then warn(tostring(err)) end
end, { nargs = "?", complete = "file", desc = "Open a local image" })

vim.api.nvim_create_user_command("ImageExternal", function(opts)
  local path = media_path(opts.args)
  if path then open_external(path) end
end, { nargs = "?", complete = "file", desc = "Open image in system viewer" })

vim.api.nvim_create_user_command("ImageHover", function()
  require("snacks").image.hover()
end, { desc = "Preview image reference under cursor" })
