-- =========================================
-- NVIM TREESITTER
-- =========================================

return {
    {
        "nvim-treesitter/nvim-treesitter",

        branch = "master",

        build = ":TSUpdate",

        lazy = false,

        config = function()

            require("nvim-treesitter.configs").setup({

                ensure_installed = {
                    "c",
                    "cpp",
                    "lua",
                    "vim",
                    "vimdoc",
                    "bash",
                    "cmake",
                    "json",
                    "markdown",
                    "markdown_inline",
                    "python",
                    "rust",
                },

                auto_install = true,

                highlight = {
                    enable = true,
                },

                indent = {
                    enable = true,
                },

            })

        end,
    },
}
