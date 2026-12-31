-- =========================================
-- LSP CONFIGURATION
-- NEOVIM NATIVE LSP
-- =========================================

-- =========================================
-- COMPLETION CAPABILITIES
-- =========================================

local capabilities =
    vim.lsp.protocol.make_client_capabilities()

-- Load blink.cmp safely
local blink_ok, blink =
    pcall(require, "blink.cmp")

if blink_ok then

    capabilities = blink.get_lsp_capabilities(
        capabilities
    )

else

    vim.notify(
        "blink.cmp is not available. Using default LSP capabilities.",
        vim.log.levels.WARN
    )

end

-- =========================================
-- CLANGD CONFIGURATION
-- =========================================

vim.lsp.config("clangd", {

    capabilities = capabilities,

})

-- Enable clangd
vim.lsp.enable("clangd")

-- =========================================
-- DIAGNOSTICS
-- =========================================

vim.diagnostic.config({

    virtual_text = {
        spacing = 4,
        prefix = "●",
    },

    signs = true,

    underline = true,

    update_in_insert = false,

    severity_sort = true,

    float = {
        border = "rounded",
        source = true,
    },

})
