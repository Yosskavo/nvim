local M = {}

function M.check_syntax()
    local file = vim.fn.expand("%")
    local cmd = string.format("flake8 %s 2>&1", vim.fn.shellescape(file))
    local output = vim.fn.systemlist(cmd)
    local title = "  Python Flake8 "

    return output, title
end

function M.execute()
    local file = vim.fn.expand("%")
    vim.cmd("silent update")
    vim.cmd("split")
    vim.fn.jobstart({ "python3", file }, { term = true })
end

return M
