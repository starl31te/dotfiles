return {
    "nvim-treesitter/nvim-treesitter",
    dependencies = {
        "nvim-treesitter/nvim-treesitter-textobjects",
    },
    build = function()
        require("nvim-treesitter.install").update({ with_sync = true })()
    end,
    event = {"BufReadPost", "BufNewFile", "BufWritePost"},
    config = function()
        require('nvim-treesitter.configs').setup{
            ensure_installed = {
                "bash",
                "cmake",
                "c",
                "cpp",
                "json",
                "lua",
                "markdown",
                "python",
                "vim",
                "yaml",
            },
            highlight = {
                enable = true,
            },
            match = {
                enable = true,
            },
            incremental_selection = {
                enable = true,
                keymaps = {
                    init_selection = "fn",
                    node_incremental = "fk",
                    scope_incremental = "fs",
                    node_decremental = "fj",
                },
            },
            textobjects = {
                enable = true,
                move = {
                    enable = true,
                    goto_next_start = {
                        ["[f"] = "@function.outer",
                        ["[c"] = "@class.outer",
                        ["[a"] = "@parameter.inner"
                    },
                    goto_next_end = {
                        ["]f"] = "@function.outer",
                        ["]c"] = "@class.outer",
                        ["]a"] = "@parameter.inner"
                    },
                    goto_previous_start = {
                        ["[F"] = "@function.outer",
                        ["[C"] = "@class.outer",
                        ["[A"] = "@parameter.inner"
                    },
                    goto_previous_end = {
                        ["]F"] = "@function.outer",
                        ["]C"] = "@class.outer",
                        ["]A"] = "@parameter.inner"
                    },
                },
            },
            indent = {
                enable = true,
            },
        }
    end,
}
