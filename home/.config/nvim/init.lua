-- {{{ options
local o = vim.o

o.undofile = true
o.confirm = true

o.number = true
o.relativenumber = true
o.winborder = 'single'
o.laststatus = 3
o.guicursor = ''

o.scrolloff = 10
o.sidescrolloff = 8
o.smoothscroll = true
o.splitright = true
o.splitbelow = true

o.expandtab = true
o.shiftwidth = 4
o.tabstop = 4
o.softtabstop = -1
o.breakindent = true
o.wrap = false
o.virtualedit = 'block'

o.ignorecase = true
o.smartcase = true

o.foldmethod = 'expr'
o.foldexpr = vim.treesitter.foldexpr
o.foldlevelstart = 99
o.fillchars = { fold = ' ' }
o.foldtext = ''
o.viewoptions = { 'folds', 'cursor' }

o.pumheight = 10
o.completeopt = { 'menu', 'menuone', 'noinsert', 'fuzzy' }
o.wildoptions = { 'pum', 'fuzzy' }
o.wildignorecase = true
o.shortmess = o.shortmess .. 'c'
-- }}}

-- {{{ keymaps
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

local map = vim.keymap.set

map('n', '<leader>w', '<cmd>w<CR>')
map('n', '<leader>q', '<cmd>q<CR>')

map({ 'n', 'x' }, '<leader>y', '"+y')
map('n', '<leader>Y', '"+y$')
map({ 'n', 'x' }, '<leader>p', '"+p')
map({ 'n', 'x' }, '<leader>P', '"+P')

map({ 'n', 'x' }, 'j', "v:count == 0 && &wrap ? 'gj' : 'j'", { expr = true })
map({ 'n', 'x' }, 'k', "v:count == 0 && &wrap ? 'gk' : 'k'", { expr = true })

map('n', '<C-A-j>', '<cmd>resize -2<CR>')
map('n', '<C-A-k>', '<cmd>resize +2<CR>')
map('n', '<C-A-h>', '<cmd>vertical resize -2<CR>')
map('n', '<C-A-l>', '<cmd>vertical resize +2<CR>')

map('n', '<leader>b', '<cmd>edit ~/notes/buffer.md<CR>')
map('n', '<leader>d', '<cmd>edit ~/notes/daily.md<CR>')
map('n', '<leader>i', '<cmd>edit ~/notes/index.md<CR>')

map('n', '<CR>', function()
    if vim.bo.buftype == '' and vim.fn.foldlevel '.' > 0 then
        return 'za'
    end
    return '<CR>'
end, { expr = true, silent = true })

map('n', '<S-CR>', function()
    if vim.bo.buftype == '' and vim.fn.foldlevel '.' > 0 then
        return 'zMzv'
    end
    return '<S-CR>'
end, { expr = true, silent = true })
-- }}}

-- {{{ autocmds
local augroup = vim.api.nvim_create_augroup('UserConfig', { clear = true })
vim.api.nvim_create_autocmd({ 'TextYankPost' }, {
    group = augroup,
    callback = function()
        vim.hl.hl_op { higroup = 'IncSearch', timeout = 250 }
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
        vim.fs.mkdir(vim.fs.dirname(file), { parents = true })
    end,
})

vim.api.nvim_create_autocmd('FileType', {
    group = augroup,
    callback = function()
        vim.opt_local.formatoptions:remove 'cro'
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
-- }}}

-- {{{ plugins
vim.pack.add {
    'https://github.com/EdenEast/nightfox.nvim',
    'https://github.com/nvim-mini/mini.nvim',
    'https://github.com/nvim-treesitter/nvim-treesitter',
    'https://github.com/neovim/nvim-lspconfig',
    'https://github.com/ibhagwan/fzf-lua',
    'https://github.com/stevearc/oil.nvim',
    'https://github.com/stevearc/conform.nvim',
    'https://github.com/MeanderingProgrammer/render-markdown.nvim',
    'https://github.com/lervag/vimtex',
}

vim.cmd 'packadd nvim.undotree'
map('n', '<leader>u', function()
    require('undotree').open { command = 'botright 40vnew' }
end)

require('nightfox').setup {
    groups = {
        all = {
            WinSeparator = { fg = '#363636' },
            QuickFixLine = { bg = 'NONE', style = 'bold' },
        },
    },
}
vim.cmd.colorscheme 'carbonfox'

require('mini.ai').setup { n_lines = 500 }
require('mini.surround').setup()
require('mini.move').setup()
require('mini.splitjoin').setup {
    mappings = {
        toggle = '',
        split = '<leader>j',
        join = '<leader>k',
    },
}

require('nvim-treesitter').install {
    'bash',
    'c_sharp',
    'cpp',
    'css',
    'gitcommit',
    'gitignore',
    'html',
    'ini',
    'javascript',
    'json',
    'latex',
    'luadoc',
    'python',
    'regex',
    'rust',
    'toml',
    'yaml',
}
vim.api.nvim_create_autocmd('FileType', {
    group = vim.api.nvim_create_augroup('TreesitterConfig', { clear = true }),
    callback = function(args)
        local ft = vim.bo[args.buf].filetype
        if ft == 'tex' or ft == 'plaintex' then
            return
        end
        pcall(vim.treesitter.start, args.buf)
    end,
})

vim.diagnostic.set = function() end
vim.lsp.enable {
    'bashls',
    'clangd',
    'cssls',
    'html',
    'jsonls',
    'lua_ls',
    'basedpyright',
    'rust_analyzer',
}

local fzf = require 'fzf-lua'
fzf.setup {
    ui_select = {},
    fzf_colors = true,
    defaults = {
        formatter = 'path.filename_first',
        file_icons = false,
        git_icons = false,
    },
    winopts = {
        border = 'single',
        preview = {
            scrollbar = false,
            border = 'single',
        },
    },
    keymap = {
        builtin = {
            true,
            ['<M-j>'] = 'preview-down',
            ['<M-k>'] = 'preview-up',
            ['<M-S-J>'] = 'preview-page-down',
            ['<M-S-K>'] = 'preview-page-up',
            ['<M-/>'] = 'toggle-preview',
            ['<M-w>'] = 'toggle-preview-wrap',
            ['<M-z>'] = 'toggle-fullscreen',
        },
    },
}
map('n', '<leader>sf', fzf.files)
map('n', '<leader>sg', fzf.live_grep)
map('n', '<leader>s.', fzf.oldfiles)
map('n', '<leader>sr', fzf.resume)
map('n', '<leader><leader>', fzf.buffers)
map('n', '<leader>/', fzf.blines)
map('n', '<leader>sn', function()
    fzf.files { cwd = vim.fn.stdpath 'config' }
end)
map('n', '<leader>nf', function()
    fzf.files { cwd = '~/notes' }
end)
map('n', '<leader>ng', function()
    fzf.live_grep { cwd = '~/notes' }
end)

require('oil').setup {
    delete_to_trash = true,
    skip_confirm_for_simple_edits = true,
    prompt_save_on_select_new_entry = true,
    constrain_cursor = 'name',
    watch_for_changes = true,
    view_options = { show_hidden = true },
    keymaps = {
        ['q'] = 'actions.close',
        ['<C-c>'] = false,
        ['='] = '<cmd>write<CR>',
    },
}
map('n', '-', '<cmd>Oil<CR>')

local conform = require 'conform'
conform.setup {
    formatters = {
        prettier = { prepend_args = { '--trailing-comma', 'none' } },
        shfmt = { prepend_args = { '-i', '4' } },
        ['tex-fmt'] = { prepend_args = { '--nowrap' } },
    },
    formatters_by_ft = {
        lua = { 'stylua' },
        c = { 'clang-format' },
        cpp = { 'clang-format' },
        cs = { 'csharpier' },
        rust = { 'rustfmt' },
        json = { 'prettier' },
        jsonc = { 'prettier' },
        python = { 'ruff_organize_imports', 'ruff_format' },
        sh = { 'shfmt' },
        bash = { 'shfmt' },
        toml = { 'taplo' },
        tex = { 'tex-fmt' },
        css = { 'prettier' },
        scss = { 'prettier' },
        less = { 'prettier' },
        html = { 'prettier' },
    },
}
map({ 'n', 'x' }, '<leader>F', function()
    conform.format { async = true }
end)

require('render-markdown').setup {
    render_modes = true,
    sign = { enabled = false },
    heading = {
        setext = false,
        width = 'block',
        icons = {},
    },
    code = {
        language_name = false,
        language_icon = false,
        width = 'block',
        border = 'thin',
        right_pad = 2,
    },
    bullet = { enabled = false },
    checkbox = {
        bullet = true,
        unchecked = { icon = '[ ]' },
        checked = { icon = '[x]', scope_highlight = '@markup.strikethrough' },
    },
    pipe_table = {
        style = 'normal',
        wrap = false,
        head = '',
    },
    quote = { repeat_linebreak = true },
    link = { enabled = false },
}

vim.g.vimtex_view_method = 'zathura_simple'
vim.g.vimtex_quickfix_open_on_warning = 0
vim.g.vimtex_compiler_latexmk = {
    out_dir = '.texbuild',
    options = { '-verbose', '-file-line-error', '-synctex=1', '-interaction=nonstopmode' },
}
-- }}}

-- vim: foldmethod=marker foldlevel=0
