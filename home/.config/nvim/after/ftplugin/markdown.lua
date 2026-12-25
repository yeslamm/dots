vim.opt_local.wrap = true
vim.opt_local.linebreak = true
vim.opt_local.conceallevel = 3
vim.opt_local.showbreak = '  '

vim.b.minisurround_config = {
    custom_surroundings = {
        ['~'] = { input = { '~~().-()~~' }, output = { left = '~~', right = '~~' } },
        ['*'] = { input = { '%*%*().-()%*%*' }, output = { left = '**', right = '**' } },
        ['$'] = { input = { '%$().-()%$' }, output = { left = '$', right = '$' } },
    },
}

vim.keymap.set('n', '<leader>x', function()
    if not vim.bo.modifiable then
        return
    end
    local line = vim.api.nvim_get_current_line()
    local toggle = function(p, c)
        return p .. (c == ' ' and 'x' or ' ') .. ']'
    end

    local updated, count = line:gsub('^(%s*[-*+]%s+%[)([ xX])%]', toggle, 1)
    if count == 0 then
        updated, count = line:gsub('^(%s*%d+[.)]%s+%[)([ xX])%]', toggle, 1)
    end
    if count > 0 then
        vim.api.nvim_set_current_line(updated)
    end
end, { buffer = true })

vim.keymap.set('n', '<leader>D', function()
    vim.api.nvim_put({ os.date '# %A %b %d' }, 'l', true, false)
end, { buffer = true })
