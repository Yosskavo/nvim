local navigation = require("core.navigation")
local keys = {
  { "gd", "definition", "Go to definition" },
  { "gD", "declaration", "Go to declaration" },
  { "gi", "implementation", "Go to implementation" },
  { "gy", "type_definition", "Go to type definition" },
  { "grr", "references", "Find references" },
  { "<leader>cd", "definition", "Go to definition" },
  { "<leader>cD", "declaration", "Go to declaration" },
  { "<leader>ci", "implementation", "Go to implementation" },
  { "<leader>cy", "type_definition", "Go to type definition" },
  { "<leader>cr", "references", "Find references" },
}
for _, item in ipairs(keys) do
  local kind = item[2]
  vim.keymap.set("n", item[1], function() navigation.go(kind) end, { silent = true, desc = item[3] })
end
vim.keymap.set("n", "<leader>cG", navigation.search, { desc = "Search symbol text" })
