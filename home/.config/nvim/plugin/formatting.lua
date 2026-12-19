local conform = require 'conform'
conform.setup {
    format_on_save = {
        timeout_ms = 500,
        lsp_format = 'never',
    },
    formatters = {
        prettier = {
            prepend_args = { '--trailing-comma', 'none' },
        },
        shfmt = {
            prepend_args = { '-i', '4' },
        },
        ['tex-fmt'] = {
            prepend_args = { '--nowrap' },
        },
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
    },
}

vim.keymap.set({ 'n', 'x' }, '<leader>F', function()
    conform.format { async = true, lsp_format = 'never' }
end, { desc = 'Format buffer' })
