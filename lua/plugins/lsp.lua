return {
    "mason-org/mason-lspconfig.nvim",
    opts = {
        ensure_installed = {
            "html",
            "cssls",
            "ts_ls",
            "lua_ls",
            "emmet_ls",
            "pyright",
            "eslint",
            "clangd",
        },
    },
    dependencies = {
        {
            'mason-org/mason.nvim',
            opts = {
                icons = {
                    package_installed = "✓",
                    package_pending = "➜",
                    package_uninstalled = "✗"
                },
            },
        },
        {
            "neovim/nvim-lspconfig",
            lazy = false,
            config = function () 
                local capabilities = require('cmp_nvim_lsp').default_capabilities()

                local lspconfig = require('lspconfig');
                lspconfig.tsserver.setup({
                    capabilities = capabilities
                })
                lspconfig.html.setup({
                    capabilities = capabilities
                })
                lspconfig.lua_ls.setup({
                    capabilities = capabilities
                })

                vim.keymap.set('n', 'K', vim.lsp.buf.hover, {});
                vim.keymap.set('n', '<leader>gd', vim.lsp.buf.definitions, {});
                vim.keymap.set('n', '<leader>gr', vim.lsp.buf.references, {});
                vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, {});
            end
        },
    },
}
