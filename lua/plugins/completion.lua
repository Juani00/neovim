-- =========================================
-- BLINK.CMP
-- AUTOCOMPLETION ENGINE
-- =========================================

return {
    {
        "saghen/blink.cmp",

        version = "1.*",

        dependencies = {
            "rafamadriz/friendly-snippets",
        },

        opts = {
            keymap = {
                preset = "default",
            },

            appearance = {
                nerd_font_variant = "mono",
            },

            completion = {
                menu = {
                    border = "rounded",
                },

                documentation = {
                    auto_show = true,
                    auto_show_delay_ms = 500,
                    window = {
                        border = "rounded",
                    },
                },

                ghost_text = {
                    enabled = true,
                },
            },

            signature = {
                enabled = true,
                window = {
                    border = "rounded",
                },
            },
        },
    },
}
