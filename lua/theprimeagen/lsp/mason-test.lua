return {
    'mason-org/mason-lspconfig.nvim',
    opts = {
        ensure_installed = {
            'html',
            'ts_ls',
            'cssls',
            'lua_ls',
            'pyright',
            'eslint',
            'clangd',
        },
    },
    dependencies = {
        {
            'mason-org/mason',
            opts = {
                ui = {
                    icons = {
                        package_installed = "✓",
                        package_pending = "➜",
                        package_uninstalled = "✗"
                    },
                },
            },
        },
        'neovim/nvim-lspconfig',
    },
}
