require('luasnip.loaders.from_vscode').lazy_load()

require('luasnip.loaders.from_lua').lazy_load {
    paths = { vim.fn.stdpath 'config' .. '/snippets' },
}

require('blink.cmp').setup {

    snippets = {
        preset = 'luasnip',
    },

    appearance = {
        use_nvim_cmp_as_default = true,
    },
    signature = {
        enabled = true,
        trigger = {
            show_on_trigger_character = false,
            show_on_insert_on_trigger_character = false,
        },
        window = {
            border = 'single',
        },
    },

    completion = {
        menu = {
            auto_show = false,
            draw = {
                columns = {
                    { 'kind_icon' },
                    { 'label', 'label_description', gap = 1 },
                    { 'kind' },
                },
            },
        },
        documentation = {
            auto_show = false,
            window = { border = 'single' },
        },
        ghost_text = {
            enabled = false,
        },
        list = {
            selection = {
                preselect = false,
                auto_insert = false,
            },
        },
    },

    sources = {
        default = { 'lazydev', 'lsp', 'path', 'snippets', 'buffer' },
        providers = {
            lazydev = {
                name = 'LazyDev',
                module = 'lazydev.integrations.blink',
                score_offset = 100,
            },
            buffer = {
                min_keyword_length = 3,
                max_items = 4,
            },
        },
    },
}
