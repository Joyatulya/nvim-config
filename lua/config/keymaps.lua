-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

local normal = "n"
map({ "n" }, "<leader>rr", vim.lsp.buf.rename, { desc = "Rename variable" })
map({ "n" }, "<leader>rz", ":source $MYVIMRC<CR>", { desc = "Reload nvim" })

map({ "n", "i" }, "<a-e>", "<c-w>k", { desc = "Move to window above" })
map({ "n", "i" }, "<a-n>", "<c-w>j", { desc = "Move to window below" })
map({ "n", "i" }, "<a-m>", "<c-w>h", { desc = "Move to window left" })
map({ "n", "i" }, "<a-i>", "<c-w>l", { desc = "Move to window right" })

map({ "n", "i" }, "<C-S-Down>", ":cnext<CR>", { desc = "Move down in quickfix" })
map({ "n", "i" }, "<C-S-Up>", ":cprev<CR>", { desc = "Move Up in quickfix" })

-- Colemak navigation chords: l = next, L = previous
local layout = os.getenv("KEYBOARD_LAYOUT")
if layout == "colemak" then
  --Quickfix
  map({ "n" }, "lc", ":cnext<CR>", { desc = "Quickfix: Next" })
  map({ "n" }, "jc", ":cprev<CR>", { desc = "Quickfix: Previous" })

  -- Search results (location list)
  map({ "n" }, "ls", ":lnext<CR>", { desc = "Location list: Next" })
  map({ "n" }, "js", ":lprev<CR>", { desc = "Location list: Previous" })

  -- LSP diagnostics
  map({ "n" }, "ld", vim.diagnostic.goto_next, { desc = "Diagnostic: Next" })
  map({ "n" }, "jd", vim.diagnostic.goto_prev, { desc = "Diagnostic: Previous" })

  -- Location list (same as search results, but explicit)
  map({ "n" }, "ll", ":lnext<CR>", { desc = "Location list: Next (alt)" })
  map({ "n" }, "jl", ":lprev<CR>", { desc = "Location list: Previous (alt)" })
end
