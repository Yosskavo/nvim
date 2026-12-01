local state = require("core.state")
local project = require("core.project")
vim.api.nvim_create_user_command("ProjectBookmark", function()
  local root = project.root()
  local items = state.get("project_bookmarks", {})
  for _, path in ipairs(items) do
    if path == root then vim.notify("Already bookmarked: " .. root); return end
  end
  items[#items + 1] = root
  table.sort(items)
  if state.set("project_bookmarks", items) then vim.notify("Bookmarked: " .. root) end
end, { desc = "Bookmark current project" })
vim.api.nvim_create_user_command("ProjectBookmarks", function()
  local items = state.get("project_bookmarks", {})
  vim.ui.select(items, { prompt = "Open bookmarked project" }, function(path)
    if not path or type(path) ~= "string" then return end
    if vim.fn.isdirectory(path) ~= 1 then vim.notify("Project no longer exists: " .. path, vim.log.levels.WARN); return end
    require("telescope.builtin").find_files({ cwd = path })
  end)
end, { desc = "Browse bookmarked projects" })
vim.api.nvim_create_user_command("ProjectBookmarkRemove", function()
  local items = state.get("project_bookmarks", {})
  vim.ui.select(items, { prompt = "Remove project bookmark" }, function(path)
    if not path then return end
    local kept = {}
    for _, item in ipairs(state.get("project_bookmarks", {})) do
      if item ~= path then kept[#kept + 1] = item end
    end
    state.set("project_bookmarks", kept)
  end)
end, { desc = "Remove a saved project bookmark" })
