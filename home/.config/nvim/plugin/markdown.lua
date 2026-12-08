require('render-markdown').setup {
    render_modes = true,

    sign = { enabled = false },

    completions = {
        blink = { enabled = true },
    },

    heading = {
        setext = false,
        width = 'block',
        icons = {},
        right_pad = 1,
    },

    code = {
        width = 'block',
        border = 'thick',
        right_pad = 2,
    },

    bullet = {
        icons = { '•', '-', '▸', '▪' },
    },

    checkbox = {
        bullet = true,
        unchecked = { icon = '[ ]' },
        checked = {
            icon = '[x]',
            scope_highlight = '@markup.strikethrough',
        },
    },

    pipe_table = {
        style = 'normal',
        wrap = false,
        head = '',
    },

    quote = {
        repeat_linebreak = true,
    },

    link = { enabled = false },
}

local normal = vim.api.nvim_get_hl(0, { name = 'Normal', link = false })
vim.api.nvim_set_hl(0, 'RenderMarkdownBullet', { fg = normal.fg, bg = 'NONE' })
