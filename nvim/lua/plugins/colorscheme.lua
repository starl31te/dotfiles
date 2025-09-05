return {
    {
        "catppuccin/nvim",
        name = "catppuccin", 
        priority = 1000,
        config = function()
            require("catppuccin").setup({
                color_overrides = {
                    macchiato = {
                        base = "#242a3a",
                        mantle = "#1f2030",
                        text = "#f0edf5",
                    },
                },
                flavour = "macchiato", -- latte, frappe, macchiato, mocha
            })
            vim.cmd.colorscheme("catppuccin")
        end,
    },
}
