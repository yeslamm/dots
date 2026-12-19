local notes_dir = vim.fn.expand '~/notes'
local map = vim.keymap.set

local function open_note(full_path)
    vim.fs.mkdir(vim.fs.dirname(full_path), { parents = true })
    vim.cmd.edit(full_path)
end

map('n', '<leader>nn', function()
    open_note(notes_dir .. '/log.md')
end, { desc = 'Log' })

map('n', '<leader>nl', function()
    open_note(notes_dir .. '/later.md')
end, { desc = 'Later' })

map('n', '<leader>nf', function()
    require('fzf-lua').files { cwd = notes_dir }
end, { desc = 'Find' })

map('n', '<leader>ng', function()
    require('fzf-lua').live_grep { cwd = notes_dir }
end, { desc = 'Grep' })
