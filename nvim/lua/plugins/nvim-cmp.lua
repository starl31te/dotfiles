return {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
    },
    config = function()
        local cmp = require('cmp')
        cmp.setup({
            completion = {
                completeopt = "menu,menuone,noinsert",
            },
            preselect = cmp.PreselectMode.None,
            -- Basic mapping preset
            mapping = cmp.mapping.preset.insert({
                -- Select next/previous item
                ['<C-n>'] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Insert }),
                ['<C-p>'] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Insert }),

                -- Scroll documentation
                ['<C-d>'] = cmp.mapping.scroll_docs(-4),
                ['<C-u>'] = cmp.mapping.scroll_docs(4),

                -- Abort completion
                ['<C-e>'] = cmp.mapping.abort(), -- Or use <Esc> if you prefer: cmp.mapping.abort()

                -- Accept completion:
                -- Primarily use <CR> to confirm the selected item.
                -- If no item is selected, <CR> behaves normally (inserts newline).
                ['<CR>'] = cmp.mapping.confirm({ select = true }),

                -- Manually trigger completion (optional but useful)
                ['<C-Space>'] = cmp.mapping.complete(),

                -- Simple Tab mapping for selection (no snippet logic)
                ['<Tab>'] = cmp.mapping(function(fallback)
                    if cmp.visible() then
                        cmp.select_next_item()
                    else
                        -- If no completion visible, fallback to default Tab behavior (indentation)
                        -- Or potentially trigger completion if desired:
                        -- cmp.complete()
                        fallback()
                    end
                end, { "i", "s" }), -- Run in insert and select mode

                ['<S-Tab>'] = cmp.mapping(function(fallback)
                    if cmp.visible() then
                        cmp.select_prev_item()
                    else
                        fallback() -- Fallback to default Shift-Tab behavior
                    end
                end, { "i", "s" }), -- Run in insert and select mode
            }),
        })
    end,

}
