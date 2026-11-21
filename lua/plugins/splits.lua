return {
  "smart-splits-nvim/smart-splits.nvim",
  version = "^3.0.0",
  lazy = false,
  keys = {
    -- Zwischen Splits wechseln (Strg + h/j/k/l)
    { "<C-h>", function() require("smart-splits").move_cursor_left() end, desc = "Move to left split" },
    { "<C-j>", function() require("smart-splits").move_cursor_down() end, desc = "Move to down split" },
    { "<C-k>", function() require("smart-splits").move_cursor_up() end, desc = "Move to up split" },
    { "<C-l>", function() require("smart-splits").move_cursor_right() end, desc = "Move to right split" },

    -- Größe der Splits ändern (Alt + h/j/k/l)
    { "<A-h>", function() require("smart-splits").resize_left() end, desc = "Resize split left" },
    { "<A-j>", function() require("smart-splits").resize_down() end, desc = "Resize split down" },
    { "<A-k>", function() require("smart-splits").resize_up() end, desc = "Resize split up" },
    { "<A-l>", function() require("smart-splits").resize_right() end, desc = "Resize split right" },
  },
}

