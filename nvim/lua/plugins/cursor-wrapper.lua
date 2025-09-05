return {
    --"cursor-wrapper.nvim",
    --dev = true,
    --dir = vim.fn.expand("~/Dev/a/cursor-wrapper.nvim"),
    'starl31te/cursor-wrapper.nvim',

    config = function()
        local cursor_wrapper = require("cursor-wrapper")
        cursor_wrapper.setup({
            context_method = 'text', -- Or 'path'
            split_position  = 'right',
            split_size = 0.4,
            rules_path = vim.fn.expand("~/.cursor/rules/rules.md")
        })

        vim.keymap.set({ "n", "v" }, "<leader>cc", cursor_wrapper.open_cursor_terminal, {
            desc = "Toggle Cursor chat with context",
        })

        vim.keymap.set("n", "<leader>cn", cursor_wrapper.open_cursor_terminal_no_context, {
            desc = "Toggle Cursor chat without context",
        })

        vim.keymap.set("t", "<Esc><Esc>", cursor_wrapper.smart_escape, {
            desc = "Exit Cursor Chat terminal",
            silent = true,
        })
    end,
}
