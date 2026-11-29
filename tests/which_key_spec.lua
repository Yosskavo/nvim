local M = dofile("lua/core/key_categories.lua")
local config = dofile("lua/config/which-key.lua")
local mapped, writes = {}, {}
vim = {
  fn = { maparg = function(lhs, mode, abbr, dict)
    assert(mode == "n" and not abbr and dict)
    return mapped[lhs] and { rhs = mapped[lhs], buffer = 0 } or {}
  end },
  keymap = { set = function(mode, lhs, rhs, opts)
    assert(mode == "n" and opts.remap and opts.silent and opts.desc ~= "")
    mapped[lhs] = rhs
    writes[#writes + 1] = lhs
  end },
}
local function reset() mapped, writes = {}, {} end
local function test(name, f) f(); print("PASS " .. name) end
test("all aliases have unique preferred keys", function()
  local seen = {}
  for _, item in ipairs(M.aliases) do
    assert(item[1] ~= item[2] and not seen[item[1]])
    seen[item[1]] = true
  end
  for _, item in ipairs(M.aliases) do assert(not seen[item[2]], "alias chain") end
end)
test("all normal categories have unique prefixes and icons", function()
  local seen, count = {}, 0
  for _, spec in ipairs(config.spec()) do
    if spec.group and not spec.mode then
      assert(not seen[spec[1]] and spec.icon.icon ~= "" and spec.group ~= "")
      seen[spec[1]], count = true, count + 1
    end
  end
  assert(count == 25)
end)
test("existing mappings retain their original and expose an alias", function()
  reset()
  for _, item in ipairs(M.aliases) do mapped[item[2]] = "<cmd>Original<CR>" end
  local hidden = M.setup()
  assert(#hidden == #M.aliases and #writes == #M.aliases)
  for i, item in ipairs(M.aliases) do
    assert(mapped[item[1]] == item[2])
    assert(mapped[item[2]] == "<cmd>Original<CR>")
    assert(hidden[i][1] == item[2] and hidden[i].hidden)
  end
end)
test("missing originals never create phantom actions", function()
  reset()
  assert(#M.setup() == 0 and #writes == 0)
end)
test("preferred user mapping is never overwritten", function()
  reset()
  local item = M.aliases[1]
  mapped[item[1]], mapped[item[2]] = "personal", "original"
  assert(#M.setup() == 0 and #writes == 0)
  assert(mapped[item[1]] == "personal")
end)
print("5 tests passed")
