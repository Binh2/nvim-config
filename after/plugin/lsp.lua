vim.lsp.enable('lua_ls')

vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.date.client_id)
        if client:supports_method('textDocument/completion') then
            vim.opt.completeopt = { 'menu', 'menuone', 'noinsert', 'fuzzy', 'popup' }
            vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
            vim.keymap.set('i', '<C-Space>', function()
                vim.lsp.completion.get()
            end)
        end
    end,
})

--vim.diagnostic.config({





--local lsp = require('lsp-zero')
--
--lsp.ensure_installed({
--	'tsserver',
--	env'eslint',
--	'sumneko_lua',
--	'rust-analyzer',
--})
--
--local cmp = require('cmp')
--local cmp_select = {behavior = cmp.SelectBehavior.Select}
--local cmp_mappings = lsp.defaults.cmp_mappings({
--	['<C-p>'] = cmp.mapping.select_prev_item(cmp_select),
--	['<C-n>'] = cmp.mapping.select_next_item(cmp_select),
--	['<C-y>'] = cmp.mapping.confirm({ select = true}),
--	['<C-Space>'] = cmp.mapping.complete(),
--})
--
--lsp.set_preferences({
--	sign_icons = {}
--})
--
--lsp.setup_nvim_cmp({
--	mapping = cmp_mappings
--})
--
--lsp.on_attach(function(client, bufnr)
--	print("help")
--	local opts = {buffer = bufnr, remap = false}
--
--	vim.keymap.set('n', 'gd', function() vim.lsp.buf.definition() end, opts)
--	vim.keymap.set('n', 'K', function() vim.lsp.buf.hover() end, opts)
--	vim.keymap.set('n', '<leader>vws', function() vim.lsp.buf.workspace_symbol() end, opts)
--	vim.keymap.set('n', '<leader>vd', function() vim.diagnostic.open_float() end, opts)
--	vim.keymap.set('n', '[d', function() vim.diagnostic.goto_next() end, opts)
--	vim.keymap.set('n', ']d', function() vim.diagnostic.goto_prev() end, opts)
--	vim.keymap.set('n', '<leader>vca', function() vim.lsp.buf.code_action() end, opts)
--	vim.keymap.set('n', '<leader>vrr', function() vim.lsp.buf.references() end, opts)
--	vim.keymap.set('n', '<leader>vrn', function() vim.lsp.buf.rename() end, opts)
--	vim.keymap.set('n', '<C-h>', function() vim.lsp.buf.signature_help() end, opts)
--end)
--
--lsp.setup()
