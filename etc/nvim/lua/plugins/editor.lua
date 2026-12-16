return {
    { 'simnalamburt/vim-mundo' },
    { 'christoomey/vim-tmux-navigator' },
    { 'francoiscabrol/ranger.vim' },
    { 'tpope/vim-fugitive' },
    {
        'nvim-lualine/lualine.nvim',
        opts = {
            options = {
                icons_enabled = false,
                theme = {
                    normal   = { a = { fg = '#00005f', bg = '#5f87af' }, b = { fg = '#ffffff', bg = '#444444' }, c = { fg = '#9cffd3', bg = '#202020' } },
                    insert   = { a = { fg = '#00005f', bg = '#5f87af' } },
                    visual   = { a = { fg = '#00005f', bg = '#5f87af' } },
                    replace  = { a = { fg = '#00005f', bg = '#5f87af' } },
                    command  = { a = { fg = '#00005f', bg = '#5f87af' } },
                    inactive = { a = { fg = '#00005f', bg = '#5f87af' }, b = { fg = '#ffffff', bg = '#444444' }, c = { fg = '#9cffd3', bg = '#202020' } },
                },
                component_separators = '',
                section_separators = '',
            },
        },
    },
    { 'tpope/vim-surround' },
    { 'junegunn/fzf', build = ':call fzf#install()' },
    { 'junegunn/fzf.vim' },
    {
        'nvim-treesitter/nvim-treesitter',
        enabled = not vim.g.lite,
        lazy = false,
        build = ':TSUpdate',
        config = function()
            local parsers = { 'python', 'go', 'haskell', 'terraform', 'lua', 'bash', 'vim', 'vimdoc', 'yaml', 'json', 'markdown', 'odin' }
            require('nvim-treesitter').install(parsers)

            vim.api.nvim_create_autocmd('FileType', {
                group = vim.api.nvim_create_augroup('UserTreesitter', { clear = true }),
                callback = function(ev)
                    local lang = vim.treesitter.language.get_lang(vim.bo[ev.buf].filetype)
                    if vim.tbl_contains(parsers, lang) then
                        pcall(vim.treesitter.start, ev.buf, lang)
                    end
                end,
            })
        end,
    },
}
