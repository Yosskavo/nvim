local function run(opts)
  if vim.fn.executable("valgrind") ~= 1 then
    vim.notify("Valgrind is not installed", vim.log.levels.WARN)
    return
  end
  local target = opts.args ~= "" and vim.fn.expand(opts.args) or nil
  if not target then
    for _, candidate in ipairs({ "./out", "./a.out" }) do
      if vim.fn.executable(candidate) == 1 then target = candidate; break end
    end
  end
  if not target or vim.fn.executable(target) ~= 1 then
    vim.notify("Compile first, then run :Valgrind ./binary", vim.log.levels.WARN)
    return
  end
  vim.cmd("split")
  local id = vim.fn.jobstart({ "valgrind", "--leak-check=full", "--show-leak-kinds=all",
    "--track-origins=yes", "--", target }, { term = true })
  if id <= 0 then vim.notify("Unable to start Valgrind", vim.log.levels.ERROR) end
end

for _, name in ipairs({ "Valgrind", "Leaks" }) do
  vim.api.nvim_create_user_command(name, run, {
    nargs = "?", complete = "file", desc = "Run Valgrind on a compiled executable",
  })
end
