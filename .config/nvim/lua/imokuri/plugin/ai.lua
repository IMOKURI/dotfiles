return {
    {
        "github/copilot.vim",
        event = {
            "CmdlineEnter",
            "InsertEnter",
        },
        init = function() vim.g.copilot_no_tab_map = true end,
        config = function()
            vim.keymap.set("i", "<C-\\>", 'copilot#Accept("<CR>")', { expr = true, replace_keycodes = false })
        end,
    },

    {
        "olimorris/codecompanion.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-treesitter/nvim-treesitter",
            "ravitemer/codecompanion-history.nvim",
        },
        event = "VeryLazy",
        keys = {
            { "<Leader>a", "<Cmd>CodeCompanionActions<CR>", mode = { "n", "x" } },
            { "<Leader>h", "<Cmd>CodeCompanionHistory<CR>", mode = "n" },
        },
        opts = {
            ignore_warnings = true,
            opts = {
                language = "Japanese",
            },
            display = {
                chat = {
                    intro_message = "( ･ ´｀(●) .oO( Zzz... )",
                },
            },
            extensions = {
                history = {
                    enabled = true,
                },
            },
        },
    },
}
