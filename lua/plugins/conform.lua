return {
  "stevearc/conform.nvim",
  cmd = { "ConformInfo" },
  keys = {
    { "<leader>cf", function()
      require("conform").format({ async = true, lsp_format = "fallback" })
    end, mode = { "n", "v" }, desc = "Format code" },
  },
  opts = {
    notify_on_error = true,
    formatters_by_ft = {
      c = { "clang-format" },
      cpp = { "clang-format" },
      go = { "goimports", "gofmt", stop_after_first = true },
      python = { "ruff_format", "black", stop_after_first = true },
      lua = { "stylua" },
      zig = { "zigfmt" },
      odin = { "odinfmt" },
    },
  },
}
