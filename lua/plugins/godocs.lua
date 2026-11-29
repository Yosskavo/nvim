return {
  "fredrikaverpil/godoc.nvim",
  version = "*",
  cmd = { "GoDoc" },
  dependencies = {
    { "nvim-telescope/telescope.nvim" },
    -- { "nvim-telescope/telescope.nvim" }, -- optional
    -- { "echasnovski/mini.pick" }, -- optional
    -- { "ibhagwan/fzf-lua" }, -- optional
  },
  build = "go install github.com/lotusirous/gostdsym/stdsym@latest",
}
