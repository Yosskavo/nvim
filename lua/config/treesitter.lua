return function(_, opts)
  vim.treesitter.language.register("bash", "zsh")
  vim.treesitter.language.register("odin", "inv")
  local ts = require("nvim-treesitter")
  ts.setup({ install_dir = vim.fn.stdpath("data") .. "/site" })
  if vim.env.INVERTED_OFFLINE == "1" then return end
  local missing = {}
  for _, bin in ipairs({ "tree-sitter", "curl", "tar" }) do
    if vim.fn.executable(bin) ~= 1 then missing[#missing + 1] = bin end
  end
  if vim.fn.executable("cc") ~= 1 and vim.fn.executable("gcc") ~= 1
    and vim.fn.executable("clang") ~= 1 then missing[#missing + 1] = "C compiler" end
  if #missing > 0 then
    vim.schedule(function()
      vim.notify("Tree-sitter parser installation unavailable: " .. table.concat(missing, ", ")
        .. ". Existing parsers and syntax fallback remain usable.", vim.log.levels.WARN)
    end)
    return
  end
  local installed = {}
  for _, lang in ipairs(ts.get_installed()) do installed[lang] = true end
  local wanted = {}
  for _, lang in ipairs(opts.ensure_installed or {}) do
    if not installed[lang] then wanted[#wanted + 1] = lang end
  end
  if #wanted > 0 then
    local ok, err = pcall(ts.install, wanted)
    if not ok then vim.notify("Tree-sitter install failed: " .. tostring(err), vim.log.levels.WARN) end
  end
end
