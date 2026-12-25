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

vim.keymap.set('n', '<Tab>', ']]', { buffer = true, remap = true })
vim.keymap.set('n', '<S-Tab>', '[[', { buffer = true, remap = true })

vim.keymap.set('n', '<leader>nh', function()
    require('fzf-lua').grep_curbuf { search = '^#+ ', no_esc = true }
end, { buffer = true })

local group = vim.api.nvim_create_augroup('MarkdownFolds', { clear = false })
vim.api.nvim_clear_autocmds { group = group, buffer = 0 }

local function can_save_view(buf)
    local name = vim.api.nvim_buf_get_name(buf)
    return vim.api.nvim_get_current_buf() == buf
        and vim.bo[buf].buftype == ''
        and name ~= ''
        and vim.uv.fs_stat(name) ~= nil
        and vim.api.nvim_win_get_config(0).relative == ''
        and not vim.wo.diff
end

vim.api.nvim_create_autocmd('BufWinLeave', {
    group = group,
    buffer = 0,
    callback = function(args)
        if can_save_view(args.buf) then
            vim.cmd 'silent! mkview'
        end
    end,
})

vim.api.nvim_create_autocmd('BufWinEnter', {
    group = group,
    buffer = 0,
    callback = function(args)
        if can_save_view(args.buf) then
            vim.cmd 'silent! loadview'
        end
    end,
})
