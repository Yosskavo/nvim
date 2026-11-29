vim.api.nvim_create_user_command("Disassemble", function(opts)
  local path = vim.fn.fnamemodify(opts.args, ":p")
  if opts.args == "" or vim.fn.filereadable(path) ~= 1 then
    vim.notify("Usage: :Disassemble <compiled binary or object>", vim.log.levels.WARN); return
  end
  local bin = vim.fn.executable("llvm-objdump") == 1 and "llvm-objdump" or "objdump"
  if vim.fn.executable(bin) ~= 1 then vim.notify("Install objdump or llvm-objdump", vim.log.levels.WARN); return end
  vim.system({ bin, "-d", path }, { text = true }, vim.schedule_wrap(function(result)
    if result.code ~= 0 then vim.notify(result.stderr or "Disassembly failed", vim.log.levels.ERROR); return end
    local buf = vim.api.nvim_create_buf(false, true)
    vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.split(result.stdout or "", "\n", { plain = true }))
    vim.bo[buf].filetype = "asm"
    vim.bo[buf].modifiable = false
    vim.bo[buf].bufhidden = "wipe"
    vim.cmd("botright split")
    vim.api.nvim_win_set_buf(0, buf)
    vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = buf })
  end))
end, { nargs = 1, complete = "file", desc = "Inspect compiled machine code without executing it" })
