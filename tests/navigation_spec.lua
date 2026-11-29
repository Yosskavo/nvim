local nav = dofile("lua/core/navigation.lua")
local clients, notices, commands, requests, timers, list, cursor = {}, {}, {}, {}, {}, nil, { 1, 0 }
local function location(file, line) return { uri = file, range = { start = { line = line, character = 0 } } } end
local function client(name, supported, result, encoding, deferred)
  return { name = name, offset_encoding = encoding or "utf-16", supported = supported,
    request = function(self, method, params, cb)
      requests[#requests + 1] = { method = method, encoding = params.encoding, context = params.context }
      if deferred then self.callback = cb else cb(nil, result) end
      return true, #requests
    end, cancel_request = function() end }
end
vim = {
  api = {
    nvim_get_current_win = function() return 1 end, nvim_get_current_buf = function() return 2 end,
    nvim_win_get_cursor = function() return cursor end, nvim_win_is_valid = function() return true end,
    nvim_win_get_buf = function() return 2 end, nvim_buf_get_changedtick = function() return 1 end,
  },
  fn = {
    getpos = function() return { 0, 1, 1, 0 } end, expand = function() return "symbol" end,
    setqflist = function(_, _, value) list = value end, settagstack = function() end,
  },
  lsp = {
    get_clients = function(opts)
      local out = {}
      for _, c in ipairs(clients) do
        if not opts.method or c.supported[opts.method] then out[#out + 1] = c end
      end
      return out
    end,
    util = {
      make_position_params = function(_, encoding) return { encoding = encoding } end,
      locations_to_items = function(locations)
        local out = {}
        for _, loc in ipairs(locations) do
          local range = loc.range or loc.targetSelectionRange
          out[#out + 1] = { filename = loc.uri or loc.targetUri, lnum = range.start.line + 1, col = 1 }
        end
        return out
      end,
    },
  },
  log = { levels = { INFO = 1, WARN = 2 } },
  notify = function(msg) notices[#notices + 1] = msg end,
  cmd = function(cmd) commands[#commands + 1] = cmd end,
  defer_fn = function(cb) timers[#timers + 1] = cb end,
}
local function test(name, fn)
  clients, notices, commands, requests, timers, list, cursor = {}, {}, {}, {}, {}, nil, { 1, 0 }
  fn()
  print("PASS " .. name)
end
local def, decl, impl, refs = "textDocument/definition", "textDocument/declaration", "textDocument/implementation", "textDocument/references"
test("no client reports diagnostic", function() nav.go("definition"); assert(#notices == 1 and not list) end)
test("single definition jumps directly", function()
  clients = { client("a", { [def] = true }, location("file:///a", 1)) }
  nav.go("definition"); assert(commands[1] == "cfirst" and #list.items == 1)
end)
test("declaration uses real server method first", function()
  clients = { client("a", { [decl] = true, [def] = true }, location("file:///a", 1)) }
  nav.go("declaration"); assert(requests[1].method == decl and #requests == 1)
end)
test("unsupported declaration falls back visibly", function()
  clients = { client("a", { [def] = true }, location("file:///a", 1)) }
  nav.go("declaration"); assert(requests[1].method == def and list.title:find("instead", 1, true))
end)
test("empty implementation falls back", function()
  local c = client("a", { [impl] = true, [def] = true }, nil)
  c.request = function(_, method, _, cb) cb(nil, method == def and location("file:///a", 1) or {}); return true, 1 end
  clients = { c }; nav.go("implementation"); assert(list.title:find("instead", 1, true))
end)
test("duplicates and mixed encodings", function()
  clients = { client("a", { [def] = true }, location("file:///a", 1), "utf-8"),
    client("b", { [def] = true }, { location("file:///a", 1), location("file:///b", 2) }, "utf-16") }
  nav.go("definition"); assert(#list.items == 2 and commands[1] == "botright copen")
  assert(requests[1].encoding == "utf-8" and requests[2].encoding == "utf-16")
end)
test("LocationLink converts", function()
  local items = nav.collect({ { encoding = "utf-16", result = { targetUri = "file:///a", targetSelectionRange = { start = { line = 4, character = 0 } } } } })
  assert(#items == 1 and items[1].lnum == 5)
end)
test("references stay in list", function()
  clients = { client("a", { [refs] = true }, location("file:///a", 1)) }
  nav.go("references"); assert(requests[1].context.includeDeclaration and commands[1] == "botright copen")
end)
test("stale response does not jump", function()
  local c = client("a", { [def] = true }, nil, nil, true)
  clients = { c }; nav.go("definition"); cursor = { 2, 0 }; c.callback(nil, location("file:///a", 1)); assert(not list)
end)
test("timeout is reported and late response ignored", function()
  local c = client("a", { [def] = true }, nil, nil, true)
  clients = { c }; nav.go("definition"); timers[1](); c.callback(nil, location("file:///a", 1))
  assert(#notices == 1 and notices[1]:find("timed out", 1, true) and not list)
end)
print("10 tests passed")
