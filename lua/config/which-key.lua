local M = {}

local function category(prefix, name, icon, color)
  return { prefix, group = name, icon = { icon = icon, color = color } }
end

function M.spec()
  return {
    category("<leader>b", "Buffers", "󰈚 ", "blue"),
    category("<leader>c", "Code", "󰅩 ", "cyan"),
    category("<leader>d", "Documentation", "󰈙 ", "azure"),
    category("<leader>f", "Files & Search", "󰍉 ", "blue"),
    category("<leader>g", "Peek Navigation", "󰈇 ", "cyan"),
    category("<leader>h", "Harpoon", "󰃀 ", "orange"),
    category("<leader>m", "Make", "󰆍 ", "orange"),
    category("<leader>n", "Notifications", "󰂚 ", "yellow"),
    category("<leader>r", "Refactor", "󰑕 ", "purple"),
    category("<leader>s", "Splits", "󰕰 ", "azure"),
    category("<leader>t", "Terminals", " ", "green"),
    category("<leader>u", "Editor & Settings", "󰒓 ", "purple"),
    category("<leader>w", "Workspace", "󰉋 ", "blue"),
    category("<leader>x", "Diagnostics", "󰒡 ", "red"),

    category("<localleader>a", "AI Agents", "󰚩 ", "purple"),
    category("<localleader>D", "Debug & Memory", "󰃤 ", "red"),
    category("<localleader>f", "42 School", "󰑴 ", "green"),
    category("<localleader>g", "Git", "󰊢 ", "orange"),
    category("<localleader>i", "Images", "󰋩 ", "cyan"),
    category("<localleader>p", "Projects", "󰉋 ", "blue"),
    category("<localleader>r", "Run & Check", "󰐊 ", "green"),
    category("<localleader>s", "Sessions", "󰆓 ", "azure"),
    category("<localleader>t", "Tests", "󰙨 ", "green"),
    category("<localleader>T", "Tasks & Builds", "󰐕 ", "orange"),
    category("<localleader>y", "Typing Practice", "󰌌 ", "grey"),

    { "<leader><leader>", icon = "󰍉 " },
    { "<leader>a", icon = "󰃀 " },
    { "<leader>1", icon = "󰎤 " },
    { "<leader>2", icon = "󰎧 " },
    { "<leader>3", icon = "󰎪 " },
    { "<leader>4", icon = "󰎭 " },
    { "<leader>c", group = "Code", mode = "v", icon = "󰅩 " },
    { "<localleader>a", group = "AI Agents", mode = "v", icon = "󰚩 " },
    { "<localleader>D", group = "Debug & Memory", mode = "v", icon = "󰃤 " },
  }
end

function M.setup()
  local wk = require("which-key")
  wk.setup({
    preset = "modern",
    delay = 200,
    notify = true,
    win = {
      border = "rounded",
      padding = { 1, 2 },
      title = true,
      title_pos = "center",
      no_overlap = true,
      wo = { winblend = 0 },
    },
    layout = { width = { min = 18, max = 44 }, spacing = 3 },
    sort = { "local", "group", "alphanum", "case", "mod" },
    icons = {
      mappings = true,
      colors = true,
      breadcrumb = "»",
      separator = " ",
      group = "",
    },
    show_help = true,
    show_keys = true,
  })
  wk.add(M.spec())
  wk.add(require("core.key_categories").setup())
end

return M
