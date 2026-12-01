local uv = vim.uv or vim.loop
vim.api.nvim_create_user_command("InvertedRollback", function()
  local root = vim.fn.stdpath("state") .. "/inverted/backups"
  if not uv.fs_stat(root) then vim.notify("No backups available"); return end
  if vim.fn.executable("tar") ~= 1 then vim.notify("tar is required", vim.log.levels.WARN); return end
  local folders = {}
  for name, kind in vim.fs.dir(root) do
    if kind == "directory" and vim.fn.filereadable(root .. "/" .. name .. "/config.tar") == 1 then
      folders[#folders + 1] = name
    end
  end
  table.sort(folders, function(a, b) return a > b end)
  vim.ui.select(folders, { prompt = "Choose backup to export (current configuration is unchanged)" }, function(name)
    if not name then return end
    local source = root .. "/" .. name
    local target, err = uv.fs_mkdtemp(root .. "/recovery-XXXXXX")
    if not target then vim.notify(tostring(err), vim.log.levels.ERROR); return end
    vim.system({ "tar", "-xf", source .. "/config.tar", "-C", target }, { text = true },
      vim.schedule_wrap(function(result)
        if result.code ~= 0 then vim.notify(result.stderr or "Export failed", vim.log.levels.ERROR); return end
        vim.notify("Committed configuration exported to " .. target .. "\nLocal patch remains at " .. source .. "/local.patch. Review before restoring.")
        vim.cmd.edit(vim.fn.fnameescape(target .. "/init.lua"))
      end))
  end)
end, { desc = "Export an earlier configuration to a separate recovery directory" })
