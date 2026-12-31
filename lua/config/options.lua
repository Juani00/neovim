-- =========================================
-- EDITOR OPTIONS
-- =========================================

local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Indentation
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.smartindent = true

-- Interface
opt.termguicolors = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Window
opt.splitright = true
opt.splitbelow = true

-- Clipboard
opt.clipboard = "unnamedplus"

-- Mouse
opt.mouse = "a"

-- Backup and undo
opt.undofile = true
opt.swapfile = false
opt.backup = false

-- Completion
opt.completeopt = { "menu", "menuone", "noselect" }

-- Update timing
opt.updatetime = 250
opt.timeoutlen = 400
