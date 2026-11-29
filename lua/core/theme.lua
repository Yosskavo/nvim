local M = {}
local fallback = "shekai"
local dir = vim.fn.stdpath("data") .. "/Switcheroo"
local path = dir .. "/SelectedTheme"
local uv = vim.uv or vim.loop

local function warn(message)
  vim.notify(message, vim.log.levels.WARN, { title = "Inverted Theme" })
end

local function valid(name)
  return type(name) == "string" and name:match("^[%w_.%-]+$") ~= nil
end

local function apply(name)
  if not valid(name) then return false, "Invalid theme name" end
  return pcall(vim.cmd.colorscheme, name)
end

function M.read()
  if not uv.fs_stat(path) then return nil end
  local ok, lines = pcall(vim.fn.readfile, path)
  if not ok then return nil, tostring(lines) end
  local name = vim.trim(lines[1] or "")
  if #lines ~= 1 or not valid(name) then return nil, "Invalid saved theme" end
  return name
end

function M.save(name)
  if not valid(name) then return false, "Invalid theme name" end
  local ok, err = pcall(vim.fn.mkdir, dir, "p")
  if not ok then return false, tostring(err) end
  local tmp = path .. "." .. uv.os_getpid() .. "." .. tostring(uv.hrtime()) .. ".tmp"
  local written, result = pcall(vim.fn.writefile, { name }, tmp)
  if not written or result ~= 0 then
    pcall(uv.fs_unlink, tmp)
    return false, written and "Could not write theme file" or tostring(result)
  end
  local renamed, rename_err = uv.fs_rename(tmp, path)
  if not renamed then
    pcall(uv.fs_unlink, tmp)
    return false, tostring(rename_err)
  end
  return true
end

local function revert(name)
  if apply(name) then return end
  if not apply(fallback) then apply("default") end
end

function M.restore()
  local saved, err = M.read()
  if saved then
    local ok, reason = apply(saved)
    if ok then return saved end
    warn("Cannot restore " .. saved .. ": " .. tostring(reason))
  elseif err then
    warn("Cannot read saved theme: " .. err)
  end
  if apply(fallback) then return fallback end
  warn("Cannot load Shekai; using Neovim default")
  apply("default")
  return "default"
end

function M.select(name, previous)
  previous = previous or vim.g.colors_name or "default"
  local ok, err = apply(name)
  if ok then ok, err = M.save(name) end
  if not ok then
    revert(previous)
    warn("Cannot select " .. tostring(name) .. ": " .. tostring(err))
  end
  return ok
end

-- A preview is deliberately not a committed preference.
function M.session()
  local initial = vim.g.colors_name or "default"
  local finished = false
  return {
    preview = function(name)
      if not finished and not apply(name) then revert(initial) end
    end,
    accept = function(name)
      if finished then return false end
      if not M.select(name, initial) then return false end
      finished = true
      return true
    end,
    close = function()
      if finished then return end
      finished = true
      revert(initial)
    end,
  }
end

local builtin = {}
for name in ([=[blue darkblue default delek desert elflord evening habamax industry koehler
lunaperche morning murphy pablo peachpuff quiet retrobox ron shine slate sorbet torte unokai
vaporwave vim wildcharm zaibatsu zellner catppuccin-nvim]=]):gmatch("%S+") do
  builtin[name] = true
end

function M.picker()
  local pickers = require("telescope.pickers")
  local finders = require("telescope.finders")
  local previewers = require("telescope.previewers")
  local actions = require("telescope.actions")
  local state = require("telescope.actions.state")
  local conf = require("telescope.config").values
  local themes = {}
  for _, name in ipairs(vim.fn.getcompletion("", "color")) do
    if not builtin[name] then themes[#themes + 1] = name end
  end
  table.sort(themes)
  local session = M.session()
  pickers.new({}, {
    prompt_title = "Installed Themes",
    finder = finders.new_table({ results = themes }),
    sorter = conf.generic_sorter({}),
    previewer = previewers.new_buffer_previewer({
      define_preview = function(self, entry)
        local buf = self.state.bufnr
        vim.api.nvim_buf_set_lines(buf, 0, -1, false, {
          "-- Theme: " .. entry.value, "", "local function average(values)",
          "  local total = 0", "  for _, value in ipairs(values) do",
          "    total = total + value", "  end", "  return total / #values", "end",
          "", 'print("Average:", average({ 1, 2, 3 }))',
        })
        vim.api.nvim_set_option_value("filetype", "lua", { buf = buf })
        session.preview(entry.value)
      end,
      teardown = session.close,
    }),
    attach_mappings = function(prompt_bufnr, map)
      local function cancel()
        session.close()
        actions.close(prompt_bufnr)
      end
      map("i", "<C-c>", cancel)
      map("n", "<C-c>", cancel)
      map("n", "<Esc>", cancel)
      actions.select_default:replace(function()
        local entry = state.get_selected_entry()
        if entry and session.accept(entry.value) then actions.close(prompt_bufnr) end
      end)
      return true
    end,
  }):find()
end

function M.setup()
  M.restore()
  vim.api.nvim_create_user_command("Switcheroo", M.picker, { desc = "Choose and save a theme" })
  vim.api.nvim_create_user_command("ThemeSet", function(opts) M.select(opts.args) end,
    { nargs = 1, complete = "color", desc = "Apply and save a colorscheme" })
end

return M
