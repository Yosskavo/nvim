local M = {}

function M.setup()
  require("mason").setup({
    ui = {
      border = "rounded",
      check_outdated_packages_on_open = false,
      icons = {
        package_installed = "󱑤 ",
        package_pending = "󰦗 ",
        package_uninstalled = "󱂰 ",
      },
      height = 0.5,
      width = 0.8,
    },
    log_level = vim.log.levels.INFO,
  })
end

return M
