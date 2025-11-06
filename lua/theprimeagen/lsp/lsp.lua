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
        "neovim/nvim-lspconfig",
    },
}
