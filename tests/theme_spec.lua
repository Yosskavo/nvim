-- Standalone regression tests with a fake Neovim API; no plugins or network required.
local files, failures, alerts, calls = {}, {}, {}, {}
local path = "/data/Switcheroo/SelectedTheme"
vim = {
  g = { colors_name = "default" }, log = { levels = { WARN = 2 } },
  notify = function(msg) alerts[#alerts + 1] = msg end,
  trim = function(s) return s:match("^%s*(.-)%s*$") end,
  cmd = { colorscheme = function(name)
    calls[#calls + 1] = name
    if failures[name] then error("missing theme") end
    vim.g.colors_name = name
  end },
  fn = {
    stdpath = function() return "/data" end,
    mkdir = function() end,
    readfile = function(p) if failures.read then error("unreadable") end; return assert(files[p]) end,
    writefile = function(lines, p)
      if failures.write then return -1 end
      files[p] = lines; return 0
    end,
  },
  uv = {
    fs_stat = function(p) return files[p] and {} end,
    os_getpid = function() return 42 end, hrtime = function() return 123 end,
    fs_rename = function(a,b)
      if failures.rename then return nil, "denied" end
      files[b], files[a] = files[a], nil; return true
    end,
    fs_unlink = function(p) files[p] = nil; return true end,
  },
}
local theme = dofile("lua/core/theme.lua")
local count = 0
local function test(name, f)
  files, failures, alerts, calls = {}, {}, {}, {}
  vim.g.colors_name = "default"
  f(); count = count + 1; print("PASS " .. name)
end
local function eq(a,b) assert(a == b, tostring(a) .. " ~= " .. tostring(b)) end
local function saved() return files[path] and files[path][1] end
test("first run falls back to Shekai", function() eq(theme.restore(), "shekai"); eq(saved(), nil) end)
test("valid saved preference restored", function() files[path] = {"tokyonight"}; eq(theme.restore(), "tokyonight") end)
test("empty preference fallback", function() files[path] = {}; eq(theme.restore(), "shekai"); assert(#alerts > 0) end)
test("invalid preference fallback", function() files[path] = {"bad | quit"}; eq(theme.restore(), "shekai"); assert(#alerts > 0) end)
test("unreadable preference fallback", function() files[path] = {"nightfox"}; failures.read = true; eq(theme.restore(), "shekai") end)
test("missing theme fallback preserves saved preference", function() files[path] = {"nightfox"}; failures.nightfox = true; eq(theme.restore(), "shekai"); eq(saved(), "nightfox") end)
test("missing Shekai falls back to default", function() failures.shekai = true; eq(theme.restore(), "default") end)
test("selection persists and restores", function() assert(theme.select("nightfox")); eq(saved(), "nightfox"); vim.g.colors_name="default"; eq(theme.restore(), "nightfox") end)
test("invalid selection leaves old preference", function() files[path]={"shekai"}; vim.g.colors_name="shekai"; failures.nightfox=true; eq(theme.select("nightfox"),false); eq(saved(),"shekai"); eq(vim.g.colors_name,"shekai") end)
test("write failure rolls back", function() files[path]={"shekai"}; vim.g.colors_name="shekai"; failures.write=true; eq(theme.select("nightfox"),false); eq(saved(),"shekai"); eq(vim.g.colors_name,"shekai"); assert(#alerts>0) end)
test("rename failure rolls back and cleans temp", function() files[path]={"shekai"}; vim.g.colors_name="shekai"; failures.rename=true; eq(theme.select("nightfox"),false); eq(saved(),"shekai"); for k in pairs(files) do eq(k,path) end end)
test("preview and cancel never save", function() files[path]={"shekai"}; vim.g.colors_name="shekai"; local s=theme.session(); s.preview("nightfox"); eq(vim.g.colors_name,"nightfox"); eq(saved(),"shekai"); s.close(); eq(vim.g.colors_name,"shekai"); s.preview("nightfox"); eq(vim.g.colors_name,"shekai") end)
test("accept then teardown preserves selection", function() vim.g.colors_name="shekai"; local s=theme.session(); s.preview("nightfox"); assert(s.accept("nightfox")); s.close(); eq(saved(),"nightfox"); eq(vim.g.colors_name,"nightfox") end)
test("failed accept can be retried", function() vim.g.colors_name="shekai"; local s=theme.session(); failures.write=true; eq(s.accept("nightfox"),false); failures.write=false; assert(s.accept("kanagawa")); s.close(); eq(saved(),"kanagawa") end)
print(count .. " tests passed")
