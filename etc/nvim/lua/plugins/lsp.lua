if vim.g.lite then return {} end

return {
    {
        'neovim/nvim-lspconfig',
    },
    {
        'mason-org/mason-lspconfig.nvim',
        opts = {
            ensure_installed = { 'pyright', 'gopls', 'terraformls', 'ols' },
        },
        dependencies = {
            { 'mason-org/mason.nvim', opts = {} },
            'neovim/nvim-lspconfig',
        },
    },
}
