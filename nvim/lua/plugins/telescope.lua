return {
    'nvim-telescope/telescope.nvim',tag = '0.1.8',
    config = function()
        local builtin = require('telescope.builtin')
        vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
        vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
        -- vim.keymap.set("n", "<leader>fG", function()
        --     local current_file_dir
        --     local current_buf_path = vim.api.nvim_buf_get_name(0)

        --     if current_buf_path and current_buf_path ~= "" then
        --         current_file_dir = vim.fn.expand('%:p:h')
        --         builtin.live_grep({
        --             cwd = current_file_dir,
        --         })
        --     else
        --         builtin.live_grep()
        --     end
        -- end, { desc = 'Telescope live grep from core dir' })
        vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
        vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
    end,
}
