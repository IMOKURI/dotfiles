local M = {}

function M.select_type()
    local _, _, type = string.find(vim.api.nvim_get_current_line(), "# (%w+) ")

    vim.cmd.normal({ '"_dip', bang = true, mods = { emsg_silent = true } })
    vim.api.nvim_buf_set_lines(0, 0, 1, true, { string.format("%s: ", type) })
    vim.cmd.normal({ "gg" })
    vim.cmd.startinsert({ bang = true })
end

return M
