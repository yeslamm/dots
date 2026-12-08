require('nvim-treesitter').install {
    'bash',
    'c_sharp',
    'cpp',
    'css',
    'diff',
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

        local stat = vim.uv.fs_stat(vim.api.nvim_buf_get_name(args.buf))
        if stat and stat.size > 100 * 1024 then
            return
        end

        if pcall(vim.treesitter.start, args.buf) then
            local lang = vim.treesitter.language.get_lang(ft)
            if lang and vim.treesitter.query.get(lang, 'indents') then
                vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end
        end
    end,
})
