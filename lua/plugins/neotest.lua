return {
  "nvim-neotest/neotest",
  dependencies = {
    "nvim-neotest/nvim-nio", "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
    "nvim-neotest/neotest-python", "fredrikaverpil/neotest-golang", "nvim-neotest/neotest-plenary",
  },
  cmd = "Neotest",
  keys = {
    { "<localleader>tn", function() require("neotest").run.run() end, desc = "Test nearest" },
    { "<localleader>tf", function() require("neotest").run.run(vim.api.nvim_buf_get_name(0)) end, desc = "Test file" },
    { "<localleader>tS", function() require("neotest").summary.toggle() end, desc = "Test summary" },
    { "<localleader>to", function() require("neotest").output.open({ enter = true }) end, desc = "Test output" },
    { "<localleader>tx", function() require("neotest").run.stop() end, desc = "Stop test" },
  },
  config = function()
    local adapters = {}
    for _, item in ipairs({ { "neotest-python", "python3" }, { "neotest-golang", "go" } }) do
      if vim.fn.executable(item[2]) == 1 then
        local ok, adapter = pcall(function() return require(item[1])({}) end)
        if ok then adapters[#adapters + 1] = adapter
        else vim.notify(item[1] .. ": " .. tostring(adapter), vim.log.levels.WARN) end
      end
    end
    adapters[#adapters + 1] = require("neotest-plenary")
    require("neotest").setup({ adapters = adapters })
  end,
}
