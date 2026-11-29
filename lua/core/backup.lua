local M = {}
local uv = vim.uv or vim.loop
local active = false
local config = vim.fn.stdpath("config")
local destination = vim.fn.stdpath("state") .. "/inverted/backups"

function M.create(done)
  done = done or function() end
  if active then done(false, "A configuration backup is already running"); return end
  if vim.fn.executable("git") ~= 1 then done(false, "Git is not available"); return end
  local ok, dir = pcall(function()
    vim.fn.mkdir(destination, "p", 448)
    local folder, err = uv.fs_mkdtemp(destination .. "/" .. os.date("%Y%m%d-%H%M%S") .. "-XXXXXX")
    assert(folder, err)
    return folder
  end)
  if not ok then done(false, tostring(dir)); return end
  active = true

  local function finish(success, message)
    active = false
    if not success then
      pcall(uv.fs_unlink, dir .. "/config.tar")
      pcall(uv.fs_unlink, dir .. "/local.patch")
      pcall(uv.fs_unlink, dir .. "/zz_local_overrides.lua")
      pcall(uv.fs_rmdir, dir)
    end
    done(success, message)
  end

  local function git(args, next_step)
    local started, err = pcall(vim.system, args, { cwd = config, text = true, timeout = 30000 },
      vim.schedule_wrap(function(result)
        if result.code ~= 0 then finish(false, result.stderr or "Git backup failed"); return end
        next_step()
      end))
    if not started then finish(false, tostring(err)) end
  end

  git({ "git", "archive", "--format=tar", "--output=" .. dir .. "/config.tar", "HEAD" }, function()
    git({ "git", "diff", "--binary", "--no-ext-diff", "--no-textconv", "--output=" .. dir .. "/local.patch", "HEAD", "--" }, function()
      local personal = config .. "/lua/core/key/zz_local_overrides.lua"
      if uv.fs_stat(personal) then
        local copied, reason = uv.fs_copyfile(personal, dir .. "/zz_local_overrides.lua")
        if not copied then finish(false, tostring(reason)); return end
      end
      finish(true, dir)
    end)
  end)
end

return M
