require('render-markdown').setup {
    render_modes = true,

    sign = { enabled = false },

    heading = {
        setext = false,
        width = 'block',
        icons = {},
        right_pad = 1,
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
