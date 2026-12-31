-- =========================================
-- TELESCOPE
-- FUZZY FINDER
-- =========================================

return {
    {
        "nvim-telescope/telescope.nvim",

        version = "*",

        dependencies = {
            "nvim-lua/plenary.nvim",
        },

        config = function()

            require("telescope").setup({

                defaults = {

                    prompt_prefix = "  ",
                    selection_caret = "  ",

                    path_display = {
                        "smart",
                    },

                    sorting_strategy = "ascending",

                    layout_config = {
                        horizontal = {
                            prompt_position = "top",
                            preview_width = 0.55,
                        },

                        width = 0.87,
                        height = 0.80,
                    },

                    border = true,

                },

                pickers = {

                    find_files = {
                        hidden = true,
                    },

                },

            })

            local builtin =
                require("telescope.builtin")

            local map = vim.keymap.set

            -- Find files
            map("n", "<leader>ff", builtin.find_files, {
                desc = "Find Files",
            })

            -- Search text in project
            map("n", "<leader>fg", builtin.live_grep, {
                desc = "Live Grep",
            })

            -- Open buffers
            map("n", "<leader>fb", builtin.buffers, {
                desc = "Find Buffers",
            })

            -- Search help
            map("n", "<leader>fh", builtin.help_tags, {
                desc = "Find Help",
            })

            -- Find current word
            map("n", "<leader>fw", builtin.grep_string, {
                desc = "Find Current Word",
            })

            -- Search LSP symbols
            map("n", "<leader>fs", builtin.lsp_document_symbols, {
                desc = "Document Symbols",
            })

            -- Search workspace symbols
            map("n", "<leader>fS", builtin.lsp_workspace_symbols, {
                desc = "Workspace Symbols",
            })

        end,
    },
}
