return {
    -- Comment
    {
        "folke/ts-comments.nvim",
        keys = {
            { "<Leader>c", "gcc", remap = true, desc = "Comment line" },
            { "<Leader>c", "gc", mode = "x", remap = true, desc = "Comment selection" },
        },
    },

    -- Sandwich
    {
        "machakann/vim-sandwich",
        event = "VeryLazy",
        init = function() vim.keymap.set({ "n", "x" }, "s", "<Nop>") end,
    },

    -- Operator
    {
        "kana/vim-operator-replace",
        dependencies = {
            "kana/vim-operator-user",
        },
        keys = {
            { "S", "<Plug>(operator-replace)", mode = { "n", "x", "o" } },
        },
    },

    -- Text Objects
    {
        "kana/vim-textobj-line",
        dependencies = {
            "kana/vim-textobj-user",
        },
        event = "VeryLazy",
    },

    -- Clever-f
    {
        "rhysd/clever-f.vim",
        keys = "f",
    },

    -- Suda
    {
        "lambdalisue/suda.vim",
        init = function() vim.g.suda_smart_edit = 1 end,
    },

    -- LineDiff
    {
        "AndrewRadev/linediff.vim",
        cmd = "Linediff",
    },

    -- Auto Indent
    {
        "vidocqh/auto-indent.nvim",
        event = "InsertEnter",
    },

    -- Auto Pairs
    {
        "windwp/nvim-autopairs",
        event = {
            "CmdlineEnter",
            "InsertEnter",
        },
        config = function()
            local npairs = require("nvim-autopairs")
            local Rule = require("nvim-autopairs.rule")

            npairs.setup()

            -- Jinja2
            npairs.add_rules({
                Rule("%", "%"):with_pair(function(opts)
                    local pair = opts.line:sub(opts.col - 1, opts.col)
                    return vim.tbl_contains({ "{}" }, pair)
                end),
                Rule(" ", " "):with_pair(function(opts)
                    local pair = opts.line:sub(opts.col - 2, opts.col + 1)
                    return vim.tbl_contains({ "{%%}" }, pair)
                end),
            })

            npairs.add_rules({
                Rule(" ", " "):with_pair(function(opts)
                    local pair = opts.line:sub(opts.col - 1, opts.col)
                    return vim.tbl_contains({ "()", "[]", "{}" }, pair)
                end),
                Rule("( ", " )")
                    :with_pair(function() return false end)
                    :with_move(function(opts) return opts.prev_char:match(".%)") ~= nil end)
                    :use_key(")"),
                Rule("{ ", " }")
                    :with_pair(function() return false end)
                    :with_move(function(opts) return opts.prev_char:match(".%}") ~= nil end)
                    :use_key("}"),
                Rule("[ ", " ]")
                    :with_pair(function() return false end)
                    :with_move(function(opts) return opts.prev_char:match(".%]") ~= nil end)
                    :use_key("]"),
            })
        end,
    },
}
