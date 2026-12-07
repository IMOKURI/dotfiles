vim.bo.tabstop = 2
vim.bo.softtabstop = 2
vim.bo.shiftwidth = 2

vim.wo.foldmethod = "marker"
vim.wo.foldmarker = "<details>,</details>"

vim.api.nvim_create_user_command("DocToc", "!doctoc %:p", { bang = true })
