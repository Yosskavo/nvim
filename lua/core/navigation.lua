local M = {}
local methods = {
  definition = "textDocument/definition",
  declaration = "textDocument/declaration",
  implementation = "textDocument/implementation",
  type_definition = "textDocument/typeDefinition",
  references = "textDocument/references",
}
local labels = {
  definition = "Definition", declaration = "Declaration", implementation = "Implementation",
  type_definition = "Type definition", references = "References",
}
local generation = 0

function M.clients(buf, kind)
  return vim.lsp.get_clients({ bufnr = buf, method = assert(methods[kind]) })
end

function M.collect(responses)
  local items, seen = {}, {}
  for _, response in ipairs(responses) do
    local result = response.result
    if type(result) == "table" then
      local locations = (result.uri or result.targetUri) and { result } or result
      local ok, converted = pcall(vim.lsp.util.locations_to_items, locations, response.encoding)
      if ok then
        for _, item in ipairs(converted) do
          local key = table.concat({ item.filename or tostring(item.bufnr or 0), item.lnum or 0,
            item.col or 0 }, "\0")
          if not seen[key] then
            seen[key] = true
            items[#items + 1] = item
          end
        end
      end
    end
  end
  table.sort(items, function(a, b)
    local af, bf = a.filename or tostring(a.bufnr or 0), b.filename or tostring(b.bufnr or 0)
    if af ~= bf then return af < bf end
    if a.lnum ~= b.lnum then return a.lnum < b.lnum end
    return a.col < b.col
  end)
  return items
end

function M.go(kind)
  assert(methods[kind], "Unknown navigation kind")
  local win, buf = vim.api.nvim_get_current_win(), vim.api.nvim_get_current_buf()
  local cursor = vim.api.nvim_win_get_cursor(win)
  local tick = vim.api.nvim_buf_get_changedtick(buf)
  local origin = vim.fn.getpos(".")
  origin[1] = buf
  local word = vim.fn.expand("<cword>")
  generation = generation + 1
  local id = generation
  local function current()
    if id ~= generation or not vim.api.nvim_win_is_valid(win)
      or vim.api.nvim_get_current_win() ~= win or vim.api.nvim_win_get_buf(win) ~= buf
      or vim.api.nvim_buf_get_changedtick(buf) ~= tick then return false end
    local pos = vim.api.nvim_win_get_cursor(win)
    return pos[1] == cursor[1] and pos[2] == cursor[2]
  end
  local function notify(message, level)
    vim.notify(message, level or vim.log.levels.INFO, { title = "LSP navigation" })
  end
  local function present(items, actual)
    local title = labels[actual]
    if actual ~= kind then
      title = labels[kind] .. " unavailable — showing definition instead"
      notify(title, vim.log.levels.WARN)
    end
    vim.fn.setqflist({}, " ", { title = title, items = items })
    if #items == 1 and kind ~= "references" then
      vim.fn.settagstack(win, { items = { { tagname = word, from = origin } } }, "t")
      vim.cmd("cfirst")
    else
      vim.cmd("botright copen")
    end
  end
  local function attempt(actual, done)
    local clients = M.clients(buf, actual)
    if #clients == 0 then done({}, "not supported"); return end
    local responses, pending, requests, finished = {}, #clients, {}, false
    local function finish(reason)
      if finished then return end
      finished = true
      if current() then done(M.collect(responses), reason) end
    end
    for _, client in ipairs(clients) do
      local c = client
      local params = vim.lsp.util.make_position_params(win, c.offset_encoding)
      if actual == "references" then params.context = { includeDeclaration = true } end
      local completed = false
      local function received(err, result)
        if completed or finished then return end
        completed = true
        if not err then responses[#responses + 1] = { result = result, encoding = c.offset_encoding } end
        pending = pending - 1
        if pending == 0 then finish("no locations") end
      end
      local ok, sent, request_id = pcall(c.request, c, methods[actual], params, received, buf)
      if ok and sent then requests[#requests + 1] = { c, request_id }
      else received(true) end
    end
    if not finished then
      vim.defer_fn(function()
        if finished then return end
        finish("request timed out")
        for _, request in ipairs(requests) do
          if request[2] then pcall(request[1].cancel_request, request[1], request[2]) end
        end
      end, 5000)
    end
  end
  if #vim.lsp.get_clients({ bufnr = buf }) == 0 then
    notify("No language server attached. Run :LspInfo or :checkhealth vim.lsp; use :LspSymbolSearch for text search.", vim.log.levels.WARN)
    return
  end
  attempt(kind, function(items, reason)
    if #items > 0 then present(items, kind); return end
    if (kind == "declaration" or kind == "implementation") and reason ~= "request timed out" then
      attempt("definition", function(fallback, fallback_reason)
        if #fallback > 0 then present(fallback, "definition")
        else notify(labels[kind] .. ": " .. reason .. "; definition: " .. fallback_reason, vim.log.levels.WARN) end
      end)
    else
      notify(labels[kind] .. ": " .. reason .. ". Use :LspSymbolSearch for text search.", vim.log.levels.WARN)
    end
  end)
end

function M.search()
  if vim.fn.executable("rg") ~= 1 then
    vim.notify("Install ripgrep for project symbol text search", vim.log.levels.WARN)
    return
  end
  require("telescope.builtin").grep_string({ search = vim.fn.expand("<cword>"),
    cwd = require("core.project").root(), use_regex = false })
end

return M
