local u = require("imokuri.util")
local group_name = "UserRuntimeConfig"

vim.api.nvim_create_augroup(group_name, {})

vim.api.nvim_create_autocmd("VimEnter", {
    group = group_name,
    callback = function()
        local root = vim.fs.root(vim.fn.getcwd(), ".git")
        if root then
            vim.api.nvim_set_current_dir(root)
        end
    end,
})
vim.api.nvim_create_autocmd({ "TextYankPost", "TextPutPost" }, {
    group = group_name,
    callback = function() vim.hl.hl_op({ higroup = "Visual", timeout = 200 }) end,
})
vim.api.nvim_create_autocmd("BufReadPost", {
    group = group_name,
    callback = function()
        local mark = vim.api.nvim_buf_get_mark(0, '"')
        local lcount = vim.api.nvim_buf_line_count(0)
        if mark[1] > 0 and mark[1] <= lcount then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
        end
    end,
})
vim.api.nvim_create_autocmd("BufEnter", {
    group = group_name,
    pattern = "COMMIT_EDITMSG",
    command = "normal! 5G",
})
vim.api.nvim_create_autocmd("TermOpen", {
    group = group_name,
    callback = function()
        vim.wo.number = false
        vim.wo.relativenumber = false
    end,
})
vim.api.nvim_create_autocmd("FileType", {
    group = group_name,
    pattern = u.treesitter_filetypes(),
    callback = function()
        -- パーサー未インストール時はエラーにせず何もしない
        if pcall(vim.treesitter.start) then
            vim.wo.foldmethod = "expr"
            vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
        end
    end,
})
vim.api.nvim_create_autocmd("FileType", {
    group = group_name,
    pattern = { "astro", "javascript", "json", "markdown", "toml", "yaml" },
    callback = function()
        vim.bo.tabstop = 2
        vim.bo.softtabstop = 2
        vim.bo.shiftwidth = 2
    end,
})
