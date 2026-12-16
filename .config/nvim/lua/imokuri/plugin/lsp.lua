return {
    {
        "rachartier/tiny-inline-diagnostic.nvim",
        event = "VeryLazy",
        opts = {},
    },
    {
        "Wansmer/symbol-usage.nvim",
        event = "VeryLazy",
        opts = {
            vt_position = "end_of_line",
        },
    },
    {
        "nvimtools/none-ls.nvim",
        event = "VeryLazy",
        config = function()
            local null_ls = require("null-ls")
            null_ls.setup()

            null_ls.register(null_ls.builtins.formatting.prettier.with({
                extra_args = function(params)
                    if params.ft == "jsonc" then
                        return { "--trailing-comma", "none" }
                    end
                    return {}
                end,
            }))
            null_ls.register(null_ls.builtins.formatting.shfmt.with({
                extra_args = function(params) return { "-i", tostring(vim.bo[params.bufnr].softtabstop) } end,
            }))
            null_ls.register(null_ls.builtins.formatting.stylua)
        end,
    },
    {
        "smjonas/inc-rename.nvim",
        event = "VeryLazy",
        opts = {},
    },
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
        },
        event = "VeryLazy",
        config = function()
            vim.diagnostic.config({
                update_in_insert = true,
                severity_sort = true,
                signs = {
                    text = {
                        [vim.diagnostic.severity.ERROR] = " ",
                        [vim.diagnostic.severity.WARN] = " ",
                        [vim.diagnostic.severity.INFO] = " ",
                        [vim.diagnostic.severity.HINT] = " ",
                    },
                    numhl = {
                        [vim.diagnostic.severity.ERROR] = "DiagnosticSignError",
                        [vim.diagnostic.severity.WARN] = "DiagnosticSignWarn",
                        [vim.diagnostic.severity.INFO] = "DiagnosticSignInfo",
                        [vim.diagnostic.severity.HINT] = "DiagnosticSignHint",
                    },
                },
            })

            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("UserLspConfig", {}),
                callback = function(event)
                    local client = assert(vim.lsp.get_client_by_id(event.data.client_id))

                    local function map(lhs, rhs) vim.keymap.set("n", lhs, rhs, { buffer = event.buf }) end

                    map("K", vim.lsp.buf.hover)
                    map("<Leader>[", function() Snacks.picker.lsp_references() end)
                    map("<Leader>]", function() Snacks.picker.lsp_definitions() end)
                    map("<Leader>j", function() vim.diagnostic.jump({ count = 1 }) end)
                    map("<Leader>k", function() vim.diagnostic.jump({ count = -1 }) end)
                    map("<Leader>r", ":IncRename ")
                    map("<Leader>x", vim.lsp.buf.code_action)
                    map("<Leader>z", function() vim.lsp.buf.format({ async = true }) end)

                    if client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint) then
                        vim.lsp.inlay_hint.enable(true, { bufnr = event.buf })
                        map("<Leader>I", function()
                            local opts = { bufnr = event.buf }
                            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(opts), opts)
                        end)
                    end
                end,
            })

            local capabilities = require("cmp_nvim_lsp").default_capabilities()
            vim.lsp.config("*", { capabilities = capabilities })

            vim.lsp.enable({ "astro", "bashls", "docker_compose_language_service", "dockerls", "lua_ls", "ruff", "ty" })
        end,
    },
}
