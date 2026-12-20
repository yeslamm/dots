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
