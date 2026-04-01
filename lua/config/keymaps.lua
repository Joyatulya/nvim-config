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

-- Colemak navigation chords: l = next, j = previous
local layout = os.getenv("KEYBOARD_LAYOUT")
if layout == "colemak" then
  -- Unmap LazyVim's default <S-l> (buffer next) to free up L chords
  vim.keymap.del("n", "<S-l>")

  -- Vertical movement with N (down) and E (up) for reduced hand strain
  map({ "n", "v" }, "n", "j", { desc = "Move down" })
  map({ "n", "v" }, "e", "k", { desc = "Move up" })

  -- Search navigation with H and Shift+H
  map({ "n", "v" }, "h", "n", { desc = "Search: Next result" })
  map({ "n", "v" }, "H", "N", { desc = "Search: Previous result" })

  -- Buffers
  map({ "n" }, "lb", ":bnext<CR>", { desc = "Buffer: Next" })
  map({ "n" }, "jb", ":bprev<CR>", { desc = "Buffer: Previous" })

  -- Quickfix
  map({ "n" }, "lc", ":cnext<CR>", { desc = "Quickfix: Next" })
  map({ "n" }, "jc", ":cprev<CR>", { desc = "Quickfix: Previous" })

  -- LSP diagnostics (all)
  map({ "n" }, "ld", vim.diagnostic.goto_next, { desc = "Diagnostic: Next" })
  map({ "n" }, "jd", vim.diagnostic.goto_prev, { desc = "Diagnostic: Previous" })

  -- LSP errors only
  map({ "n" }, "le", function() vim.diagnostic.goto_next({ severity = vim.diagnostic.severity.ERROR }) end, { desc = "Error: Next" })
  map({ "n" }, "je", function() vim.diagnostic.goto_prev({ severity = vim.diagnostic.severity.ERROR }) end, { desc = "Error: Previous" })

  -- LSP warnings only
  map({ "n" }, "lw", function() vim.diagnostic.goto_next({ severity = vim.diagnostic.severity.WARN }) end, { desc = "Warning: Next" })
  map({ "n" }, "jw", function() vim.diagnostic.goto_prev({ severity = vim.diagnostic.severity.WARN }) end, { desc = "Warning: Previous" })

  -- Location list
  map({ "n" }, "ll", ":lnext<CR>", { desc = "Location list: Next" })
  map({ "n" }, "jl", ":lprev<CR>", { desc = "Location list: Previous" })

  -- Git hunks (gitsigns)
  map({ "n" }, "lh", function() require("gitsigns").next_hunk() end, { desc = "Hunk: Next" })
  map({ "n" }, "jh", function() require("gitsigns").prev_hunk() end, { desc = "Hunk: Previous" })

  -- Todo comments
  map({ "n" }, "lt", function() require("todo-comments").jump_next() end, { desc = "Todo: Next" })
  map({ "n" }, "jt", function() require("todo-comments").jump_prev() end, { desc = "Todo: Previous" })

  -- Functions (treesitter)
  map({ "n" }, "lf", function() require("nvim-treesitter-textobjects.move").goto_next_start("@function.outer", "textobjects") end, { desc = "Function: Next" })
  map({ "n" }, "jf", function() require("nvim-treesitter-textobjects.move").goto_previous_start("@function.outer", "textobjects") end, { desc = "Function: Previous" })

  -- Classes (treesitter)
  map({ "n" }, "lk", function() require("nvim-treesitter-textobjects.move").goto_next_start("@class.outer", "textobjects") end, { desc = "Class: Next" })
  map({ "n" }, "jk", function() require("nvim-treesitter-textobjects.move").goto_previous_start("@class.outer", "textobjects") end, { desc = "Class: Previous" })

  -- Parameters (treesitter)
  map({ "n" }, "la", function() require("nvim-treesitter-textobjects.move").goto_next_start("@parameter.inner", "textobjects") end, { desc = "Parameter: Next" })
  map({ "n" }, "ja", function() require("nvim-treesitter-textobjects.move").goto_previous_start("@parameter.inner", "textobjects") end, { desc = "Parameter: Previous" })
end
