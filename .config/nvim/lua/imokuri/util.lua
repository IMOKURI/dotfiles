local M = {}

M.treesitter_parsers = {
    "astro",
    "bash",
    "css",
    "diff",
    "dockerfile",
    "git_config",
    "git_rebase",
    "gitattributes",
    "gitcommit",
    "gitignore",
    "helm",
    "html",
    "ini",
    "javascript",
    "json",
    "lua",
    "make",
    "markdown",
    "python",
    "regex",
    "terraform",
    "typescript",
    "xml",
    "yaml",
}

-- パーサー名に対応する filetype の一覧（FileType autocmd 用）
function M.treesitter_filetypes()
    local filetypes = {}
    for _, parser in ipairs(M.treesitter_parsers) do
        vim.list_extend(filetypes, vim.treesitter.language.get_filetypes(parser))
    end
    return filetypes
end

function M.foldtext()
    local pos = vim.v.foldstart
    local line = vim.api.nvim_buf_get_lines(0, pos - 1, pos, false)[1]
    local lang = vim.treesitter.language.get_lang(vim.bo.filetype)
    local ok, parser = pcall(vim.treesitter.get_parser, 0, lang)
    local query = ok and parser and vim.treesitter.query.get(parser:lang(), "highlights") or nil

    if query == nil then
        return vim.fn.foldtext()
    end

    local tree = parser:parse({ pos - 1, pos })[1]
    local result = {}

    local line_pos = 0

    local prev_range = nil

    for id, node, _ in query:iter_captures(tree:root(), 0, pos - 1, pos) do
        local name = query.captures[id]
        local start_row, start_col, end_row, end_col = node:range()
        if start_row == pos - 1 and end_row == pos - 1 then
            local range = { start_col, end_col }
            if start_col > line_pos then
                table.insert(result, { line:sub(line_pos + 1, start_col), "Folded" })
            end
            line_pos = end_col
            local text = vim.treesitter.get_node_text(node, 0)
            if prev_range ~= nil and range[1] == prev_range[1] and range[2] == prev_range[2] then
                result[#result] = { text, "@" .. name }
            else
                table.insert(result, { text, "@" .. name })
            end
            prev_range = range
        end
    end

    return result
end

function M.close_fold()
    if vim.fn.foldlevel(".") == 0 then
        vim.cmd.normal({ "zM", bang = true })
        return
    end

    local foldc_lnum = vim.fn.foldclosed(".")
    vim.cmd.normal({ "zc", bang = true })
    if foldc_lnum == -1 then
        return
    end

    if vim.fn.foldclosed(".") ~= foldc_lnum then
        return
    end
    vim.cmd.normal({ "zM", bang = true })
end

-- 移動先のウィンドウが無ければ、その方向に分割してから移動する
function M.move_win(key)
    local curwin = vim.fn.winnr()
    vim.cmd.wincmd(key)

    if curwin == vim.fn.winnr() then
        vim.cmd.wincmd((key == "j" or key == "k") and "s" or "v")
        vim.cmd.wincmd(key)
    end
end

return M
