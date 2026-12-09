return {
    { 'fatih/vim-go' },
    {
        'dense-analysis/ale',
        init = function()
            -- Language servers run through vim.lsp; ALE would start duplicate clients
            vim.g.ale_disable_lsp = 1
        end,
    },
    { 'neovimhaskell/haskell-vim' },
    { 'hashivim/vim-terraform' },
}
