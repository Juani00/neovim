
-- =========================================================
-- CODE FORMATTING
-- =========================================================

return {
    {
        "stevearc/conform.nvim",

        event = { "BufReadPre", "BufNewFile" },

        config = function()
            local conform = require("conform")

            conform.setup({
                formatters_by_ft = {
                    c = { "clang_format" },
                    cpp = { "clang_format" },
                },

                -- Formatting otomatis saat menyimpan
                -- kita aktifkan setelah pengujian manual.
                format_on_save = false,
            })

            -- Format current buffer
            vim.keymap.set("n", "<leader>cf", function()
                conform.format({
                    async = true,
                    lsp_fallback = true,
                })
            end, {
                desc = "Format C/C++ code",
            })
        end,
    },
}

