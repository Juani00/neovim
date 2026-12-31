-- =========================================
-- LAZY.NVIM PLUGIN MANAGER
-- =========================================

local lazypath = vim.fn.stdpath("data")
    .. "/lazy/lazy.nvim"

-- Check lazy.nvim installation
if not vim.uv.fs_stat(lazypath) then
    vim.notify(
        "lazy.nvim is not installed!",
        vim.log.levels.ERROR
    )

    return
end

-- Add lazy.nvim to runtime path
vim.opt.rtp:prepend(lazypath)

-- Load plugins
require("lazy").setup({

    spec = {
        { import = "plugins" },
    },

    install = {
        colorscheme = {
            "catppuccin",
        },
    },

    checker = {
        enabled = true,
        notify = false,
    },

    change_detection = {
        notify = false,
    },

    performance = {
        rtp = {
            disabled_plugins = {
                "gzip",
                "tarPlugin",
                "tohtml",
                "tutor",
                "zipPlugin",
            },
        },
    },
})
