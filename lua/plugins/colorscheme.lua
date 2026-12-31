return {
    {
        "catppuccin/nvim",
        name = "catppuccin",

        priority = 1000,

        config = function()
            require("catppuccin").setup({
                flavour = "frappe",

                transparent_background = false,

                integrations = {
                    treesitter = true,
                    native_lsp = {
                        enabled = true,
                    },
                },
            })

            vim.cmd.colorscheme("catppuccin")
        end,
    },
}
