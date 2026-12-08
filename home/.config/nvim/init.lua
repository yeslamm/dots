local opt = vim.opt

opt.undofile = true
opt.updatetime = 250
opt.timeoutlen = 300
opt.confirm = true

opt.number = true
opt.relativenumber = true
opt.winborder = 'single'
opt.signcolumn = 'yes'
opt.laststatus = 3
opt.showmode = false

opt.scrolloff = 10
opt.sidescrolloff = 8
opt.smoothscroll = true
opt.splitright = true
opt.splitbelow = true

opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4
opt.breakindent = true
opt.wrap = false
opt.virtualedit = 'block'

opt.ignorecase = true
opt.smartcase = true
opt.foldmethod = 'expr'
opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
opt.foldtext = ' '
opt.foldlevelstart = 99
opt.fillchars:append { fold = ' ' }

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

local map = vim.keymap.set

map('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Clear search highlights' })
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

map({ 'n', 'x' }, 'j', "v:count == 0 && &wrap ? 'gj' : 'j'", { expr = true, silent = true, desc = 'Down visual line' })
map({ 'n', 'x' }, 'k', "v:count == 0 && &wrap ? 'gk' : 'k'", { expr = true, silent = true, desc = 'Up visual line' })

map('n', 'x', '"_x', { desc = 'Delete character forward (void)' })
map('n', 'X', '"_X', { desc = 'Delete character backward (void)' })

map({ 'n', 'x' }, '<leader>y', '"+y', { desc = 'Yank motion to clipboard' })
map('n', '<leader>Y', '"+y$', { desc = 'Yank to end of line to clipboard' })
map({ 'n', 'x' }, '<leader>p', '"+p', { desc = 'Paste from clipboard' })
map({ 'n', 'x' }, '<leader>P', '"+P', { desc = 'Paste from clipboard (before)' })

map('n', 'J', 'mzJ`z', { desc = 'Join lines and preserve cursor' })

map('n', 'n', 'nzzzv', { desc = 'Next search centered' })
map('n', 'N', 'Nzzzv', { desc = 'Previous search centered' })

map('x', '<', '<gv', { desc = 'Decrease indent' })
map('x', '>', '>gv', { desc = 'Increase indent' })

map('n', '<C-h>', '<C-w>h', { desc = 'Move to left pane' })
map('n', '<C-j>', '<C-w>j', { desc = 'Move to lower pane' })
map('n', '<C-k>', '<C-w>k', { desc = 'Move to upper pane' })
map('n', '<C-l>', '<C-w>l', { desc = 'Move to right pane' })

map('n', '<C-A-j>', '<cmd>resize -2<CR>', { desc = 'Decrease pane height' })
map('n', '<C-A-k>', '<cmd>resize +2<CR>', { desc = 'Increase pane height' })
map('n', '<C-A-h>', '<cmd>vertical resize -2<CR>', { desc = 'Decrease pane width' })
map('n', '<C-A-l>', '<cmd>vertical resize +2<CR>', { desc = 'Increase pane width' })

map('n', '<S-h>', '<cmd>bprevious<cr>', { desc = 'Prev Buffer' })
map('n', '<S-l>', '<cmd>bnext<cr>', { desc = 'Next Buffer' })

local augroup = vim.api.nvim_create_augroup('UserConfig', { clear = true })

vim.api.nvim_create_autocmd('TextYankPost', {
    group = augroup,
    callback = function()
        vim.hl.on_yank { higroup = 'IncSearch', timeout = 250 }
    end,
})

vim.api.nvim_create_autocmd('BufReadPost', {
    group = augroup,
    callback = function(args)
        local ft = vim.bo[args.buf].filetype
        if vim.bo[args.buf].buftype ~= '' or vim.wo.diff or ft:find 'commit' or ft:find 'rebase' then
            return
        end

        local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
        if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(args.buf) then
            vim.cmd 'normal! g`"zz'
        end
    end,
})

vim.api.nvim_create_autocmd('BufWritePre', {
    group = augroup,
    callback = function(args)
        if args.match:match '^%w%w+:[\\/][\\/]' then
            return
        end
        local file = vim.uv.fs_realpath(args.match) or args.match
        vim.fn.mkdir(vim.fn.fnamemodify(file, ':h'), 'p')
    end,
})

vim.api.nvim_create_autocmd('FileType', {
    group = augroup,
    callback = function()
        vim.opt_local.formatoptions:remove { 'c', 'r', 'o' }
    end,
})

vim.api.nvim_create_autocmd('VimResized', {
    group = augroup,
    command = 'wincmd =',
})

vim.api.nvim_create_autocmd({ 'WinEnter', 'BufEnter' }, {
    group = augroup,
    callback = function()
        if vim.api.nvim_win_get_config(0).relative == '' then
            vim.opt_local.cursorline = true
        end
    end,
})

vim.api.nvim_create_autocmd('WinLeave', {
    group = augroup,
    callback = function()
        vim.opt_local.cursorline = false
    end,
})

vim.api.nvim_create_autocmd('PackChanged', {
    group = augroup,
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if name == 'nvim-treesitter' and (kind == 'install' or kind == 'update') then
            if not ev.data.active then
                vim.cmd.packadd 'nvim-treesitter'
            end
            vim.cmd 'TSUpdate'
        end
    end,
})

vim.pack.add {
    'https://github.com/EdenEast/nightfox.nvim',
    'https://github.com/nvim-mini/mini.nvim',

    'https://github.com/mason-org/mason.nvim',
    'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim',
    'https://github.com/neovim/nvim-lspconfig',
    'https://github.com/seblyng/roslyn.nvim',
    { src = 'https://github.com/mrcjkb/rustaceanvim', version = vim.version.range '^9' },
    'https://github.com/b0o/schemastore.nvim',
    'https://github.com/j-hui/fidget.nvim',
    'https://github.com/folke/lazydev.nvim',

    { src = 'https://github.com/saghen/blink.cmp', version = vim.version.range '1.x' },
    'https://github.com/rafamadriz/friendly-snippets',
    'https://github.com/L3MON4D3/LuaSnip',
    'https://github.com/stevearc/conform.nvim',
    'https://github.com/mfussenegger/nvim-lint',

    'https://github.com/nvim-treesitter/nvim-treesitter',
    'https://github.com/MeanderingProgrammer/render-markdown.nvim',
    'https://github.com/lervag/vimtex',

    'https://github.com/ibhagwan/fzf-lua',
    'https://github.com/stevearc/oil.nvim',
    'https://github.com/folke/which-key.nvim',

    'https://github.com/lewis6991/gitsigns.nvim',
}

vim.api.nvim_create_user_command('PackUpdate', function(o)
    vim.pack.update(nil, { force = o.bang })
end, { bang = true })

vim.api.nvim_create_user_command('PackClean', function()
    for _, p in ipairs(vim.pack.get()) do
        if not p.active then
            vim.pack.del { p.spec.name }
        end
    end
end, {})
