local notes_dir = vim.fn.expand '~/notes'
local map = vim.keymap.set

local function open_note(rel_path, heading)
    local full_path = notes_dir .. '/' .. rel_path
    vim.fn.mkdir(vim.fn.fnamemodify(full_path, ':h'), 'p')
    vim.cmd.edit(full_path)

    if vim.fn.getfsize(full_path) <= 0 then
        vim.api.nvim_buf_set_lines(0, 0, -1, false, { '# ' .. heading, '' })
        vim.cmd.write()
    end
end

map('n', '<leader>nd', function()
    open_note('dailies/' .. os.date '%Y-%m-%d' .. '.md', os.date '%a, %b %d')
end, { desc = 'Dailies' })

map('n', '<leader>ni', function()
    open_note('index.md', 'Index')
end, { desc = 'Index' })

map('n', '<leader>nf', function()
    require('fzf-lua').files { cwd = notes_dir }
end, { desc = 'Find' })

map('n', '<leader>ng', function()
    require('fzf-lua').live_grep { cwd = notes_dir }
end, { desc = 'Grep' })
