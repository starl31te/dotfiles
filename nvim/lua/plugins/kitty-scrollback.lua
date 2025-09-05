return {
        'mikesmithgh/kitty-scrollback.nvim',
        lazy = true,
        cmd = { 'KittyScrollbackGenerateKittens', 'KittyScrollbackCheckHealth' },
        event = { 'User KittyScrollbackLaunch' },
        opts = {
            nvim_argv = { "+colorscheme", "catppuccin" },
        },
        config = function()
            vim.keymap.set({ 'n' }, '<Esc>', '<Plug>(KsbCloseOrQuitAll)', {}) -- quit kitty-scrollback.nvim with Esc key
            require('kitty-scrollback').setup({
                config = {
                    kitty_get_text = {
                        ansi = false,
                    },
                    visual_selection_highlight_mode = 'darken',
                }
            })
        end,
}
