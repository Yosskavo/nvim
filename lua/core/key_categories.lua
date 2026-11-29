local M = {}

-- Preferred shortcuts and their backwards-compatible source mappings.
-- The original mappings remain the source of truth, including lazy.nvim callbacks.
M.aliases = {
  { "<localleader>fr", "<leader>hn", "42 rules" },
  { "<localleader>fc", "<leader>hc", "Check Norminette" },
  { "<localleader>gl", "<leader>lg", "Open LazyGit" },
  { "<localleader>Dv", "<leader>lv", "Check memory leaks" },
  { "<leader>nj", "<leader>wn", "Jump to notification" },
  { "<leader>ut", "<leader>tp", "Toggle transparency" },
  { "<leader>ui", "<leader>ti", "Toggle inlay hints" },
  { "<leader>fs", "<localleader>sw", "Spelling suggestions" },
  { "<localleader>Tr", "<localleader>tr", "Run task" },
  { "<localleader>Tl", "<localleader>tl", "Task list" },
  { "<localleader>yt", "<localleader>tt", "Typing practice" },
  { "<localleader>ys", "<localleader>ts", "Typing statistics" },
  { "<localleader>rr", "<localleader>sc", "Check and run source" },
  { "<localleader>pp", "<localleader>cp", "New project" },
  { "<localleader>pm", "<localleader>cm", "Generate Makefile" },
  { "<localleader>pc", "<localleader>cc", "Clone repository" },
  { "<leader>uu", "<localleader>cu", "Update configuration" },
  { "<leader>uz", "<localleader>z", "Focus mode" },
  { "<leader>co", "<localleader>o", "Code outline" },
  { "<leader>dw", "<localleader>m", "Contextual manual" },
  { "<leader>dc", "<leader>cm", "C++ reference under cursor" },
  { "<leader>dC", "<leader>cM", "Search C++ reference" },
  { "<leader>xe", "<localleader>e", "Error list" },
  { "<leader>ud", "<localleader>d", "Dashboard" },
}

function M.setup()
  local hidden = {}
  for _, entry in ipairs(M.aliases) do
    local preferred, original, description = entry[1], entry[2], entry[3]
    local source = vim.fn.maparg(original, "n", false, true)
    local target = vim.fn.maparg(preferred, "n", false, true)
    if next(source) ~= nil and source.buffer ~= 1 and next(target) == nil then
      vim.keymap.set("n", preferred, original, { remap = true, silent = true, desc = description })
      hidden[#hidden + 1] = { original, hidden = true }
    end
  end
  return hidden
end

return M
