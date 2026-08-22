return {
    'saghen/blink.cmp',
    dependencies = { 'rafamadriz/friendly-snippets' },
    version = '1.*',
    opts = {
        keymap = {
            preset = 'default', 
            ['<CR>'] = { 'accept', 'fallback' },
            ['<Tab>'] = { 'accept', 'fallback' }, 
        },

        appearance = {
            nerd_font_variant = 'mono'
        },
        completion = {
            documentation = {
                auto_show = true,
                auto_show_delay_ms = 200,
            },
        },
    },
}
