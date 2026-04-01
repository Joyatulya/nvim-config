return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2",
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = {},
  config = function(_, opts)
    local harpoon = require("harpoon")
    harpoon:setup(opts)

    local layout = os.getenv("KEYBOARD_LAYOUT")

    local marks
    if layout == "colemak" then
      -- Colemak DH home row
      marks = {
        { key = "a", num = 1 },
        { key = "r", num = 2 },
        { key = "s", num = 3 },
        { key = "t", num = 4 },
      }
    else
      -- Geographic QWERTY home row (skip 's' to avoid conflicts)
      marks = {
        { key = "a", num = 1 },
        { key = "s", num = 2 },
        { key = "d", num = 3 },
        { key = "f", num = 4 },
      }
    end

    for _, mark in ipairs(marks) do
      -- Lowercase: jump to file
      vim.keymap.set("n", "<leader>h" .. mark.key, function()
        harpoon:list():select(mark.num)
      end, { desc = "Harpoon: Jump to file " .. mark.num })

      -- Uppercase: set current buffer to this mark
      vim.keymap.set("n", "<leader>h" .. mark.key:upper(), function()
        harpoon:list():replace_at(mark.num)
      end, { desc = "Harpoon: Set file " .. mark.num })
    end

    -- Toggle harpoon menu: <leader>hm
    vim.keymap.set("n", "<leader>hm", function()
      harpoon.ui:toggle_quick_menu(harpoon:list())
    end, { desc = "Harpoon: Toggle menu" })
  end,
}
