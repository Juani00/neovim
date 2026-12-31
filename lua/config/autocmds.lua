-- =========================================
-- AUTOCOMMANDS
-- =========================================

local augroup = vim.api.nvim_create_augroup(
    "UserAutocmds",
    { clear = true }
)

-- Highlight text after copying
vim.api.nvim_create_autocmd("TextYankPost", {
    group = augroup,

    callback = function()
        vim.highlight.on_yank()
    end,
})

-- Remove trailing whitespace before saving
vim.api.nvim_create_autocmd("BufWritePre", {
    group = augroup,

    callback = function()
        local save_cursor = vim.fn.getpos(".")

        vim.cmd([[%s/\s\+$//e]])

        vim.fn.setpos(".", save_cursor)
    end,
})

-- Set indentation for C and C++
vim.api.nvim_create_autocmd("FileType", {
    group = augroup,

    pattern = {
        "c",
        "cpp",
        "h",
        "hpp",
    },

    callback = function()
        vim.opt_local.expandtab = true
        vim.opt_local.shiftwidth = 4
        vim.opt_local.tabstop = 4
    end,
})


-- =========================================
-- LSP ATTACH KEYMAPS
-- =========================================

vim.api.nvim_create_autocmd("LspAttach", {
    group = augroup,

    callback = function(event)

        local opts = {
            buffer = event.buf,
            silent = true,
        }

        local map = vim.keymap.set

        -- Go to definition
        map("n", "gd", vim.lsp.buf.definition, {
            buffer = event.buf,
            desc = "Go to Definition",
        })

        -- Go to declaration
        map("n", "gD", vim.lsp.buf.declaration, {
            buffer = event.buf,
            desc = "Go to Declaration",
        })

        -- Find references
        map("n", "gr", vim.lsp.buf.references, {
            buffer = event.buf,
            desc = "Find References",
        })

        -- Go to implementation
        map("n", "gi", vim.lsp.buf.implementation, {
            buffer = event.buf,
            desc = "Go to Implementation",
        })

        -- Hover documentation
        map("n", "K", vim.lsp.buf.hover, {
            buffer = event.buf,
            desc = "Hover Documentation",
        })

        -- Rename symbol
        map("n", "<leader>rn", vim.lsp.buf.rename, {
            buffer = event.buf,
            desc = "Rename Symbol",
        })

        -- Code actions
        map("n", "<leader>ca", vim.lsp.buf.code_action, {
            buffer = event.buf,
            desc = "Code Action",
        })

        -- Format document
        map("n", "<leader>f", function()
            vim.lsp.buf.format({
                async = true,
            })
        end, {
            buffer = event.buf,
            desc = "Format Document",
        })

        -- Diagnostics
        map("n", "[d", vim.diagnostic.goto_prev, {
            buffer = event.buf,
            desc = "Previous Diagnostic",
        })

        map("n", "]d", vim.diagnostic.goto_next, {
            buffer = event.buf,
            desc = "Next Diagnostic",
        })

        map("n", "<leader>e", vim.diagnostic.open_float, {
            buffer = event.buf,
            desc = "Show Diagnostic",
        })

        -- Built-in LSP completion
        vim.bo[event.buf].omnifunc = "v:lua.vim.lsp.omnifunc"

    end,
})
