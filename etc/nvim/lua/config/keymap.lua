vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspKeymaps', { clear = true }),
    callback = function(ev)
        local opts = { buffer = ev.buf }
        local list = { on_list = require('config.locations').on_list }
        local references = function() vim.lsp.buf.references(nil, list) end
        local implementation = function() vim.lsp.buf.implementation(list) end

        -- Matching existing YCM keymaps
        vim.keymap.set('n', '<leader>t', vim.lsp.buf.hover, opts)
        vim.keymap.set('n', '<leader>d', vim.lsp.buf.definition, opts)
        vim.keymap.set('n', '<leader>f', references, opts)

        -- Standard LSP keymaps
        vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
        vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
        vim.keymap.set('n', 'gi', implementation, opts)
        vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
        vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)
        vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, opts)
        vim.keymap.set('n', ']d', vim.diagnostic.goto_next, opts)

        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if client and client.name == 'ols' then
            vim.api.nvim_buf_create_user_command(ev.buf, 'OdinFormat', function()
                vim.lsp.buf.format({ bufnr = ev.buf, name = 'ols', timeout_ms = 3000 })
            end, { desc = 'Format the current Odin buffer with OLS' })
        end
    end,
})
