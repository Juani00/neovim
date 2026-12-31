-- Basic configuration
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- Load lazy.nvim and plugins
require("config.lazy")

-- Force load blink.cmp before configuring LSP
require("lazy").load({
    plugins = { "blink.cmp" },
})

-- LSP configuration
require("config.lsp")
