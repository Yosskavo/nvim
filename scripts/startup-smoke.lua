local mode = assert(arg[1], "expected safe or recovery")
assert(vim.g.inverted_safe_mode == 1, "safe mode not active")
assert(vim.fn.exists(":InvertedRecovery") == 2, "recovery command missing")
assert(vim.fn.exists(":InvertedConfig") == 2, "configuration editor missing")
local startup = require("core.startup")
if mode == "safe" then
  assert(#startup.errors == 0, "explicit safe mode has startup errors")
elseif mode == "recovery" then
  assert(#startup.errors > 0, "missing plugin manager was not reported")
  assert(startup.errors[1].name == "plugins", "unexpected startup failure")
else
  error("invalid test mode")
end
print("PASS " .. mode .. " startup")
