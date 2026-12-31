-- =========================================
-- KEYMAPS
-- =========================================

local map = vim.keymap.set

-- General
map("n", "<leader>w", "<cmd>write<CR>", {
    desc = "Save file"
})

map("n", "<leader>q", "<cmd>quit<CR>", {
    desc = "Quit window"
})

map("n", "<leader>h", "<cmd>nohlsearch<CR>", {
    desc = "Clear search highlight"
})

-- Window navigation
map("n", "<C-h>", "<C-w>h", {
    desc = "Move to left window"
})

map("n", "<C-j>", "<C-w>j", {
    desc = "Move to lower window"
})

map("n", "<C-k>", "<C-w>k", {
    desc = "Move to upper window"
})

map("n", "<C-l>", "<C-w>l", {
    desc = "Move to right window"
})

-- Window resizing
map("n", "<C-Up>", "<cmd>resize +2<CR>")
map("n", "<C-Down>", "<cmd>resize -2<CR>")
map("n", "<C-Left>", "<cmd>vertical resize -2<CR>")
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>")

-- Move selected lines
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")

-- Stay in visual mode when indenting
map("v", "<", "<gv")
map("v", ">", ">gv")
