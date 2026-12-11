---@module 'smart-splits'

require("smart-splits-backend-rex").setup({})

local ssplits = require("smart-splits")

---@type SmartSplitsConfig
---@diagnostic disable-next-line: missing-fields
ssplits.setup({
  move = {
    at_edge = "stop",
  },
  mux = {
    backend = "smart-splits-backend-rex",
  },
})

vim.keymap.set("n", "<c-h>", function() ssplits.move_cursor_left() end, { desc = "Move left" })
vim.keymap.set("n", "<c-j>", function() ssplits.move_cursor_down() end, { desc = "Move down" })
vim.keymap.set("n", "<c-k>", function() ssplits.move_cursor_up() end, { desc = "Move up" })
vim.keymap.set("n", "<c-l>", function() ssplits.move_cursor_right() end, { desc = "Move right" })
vim.keymap.set("n", "<D-h>", function() ssplits.move_cursor_left() end, { desc = "Move left" })
vim.keymap.set("n", "<D-j>", function() ssplits.move_cursor_down() end, { desc = "Move down" })
vim.keymap.set("n", "<D-k>", function() ssplits.move_cursor_up() end, { desc = "Move up" })
vim.keymap.set("n", "<D-l>", function()
  vim.print("D-L!!!")
  ssplits.move_cursor_right()
end, { desc = "Move right" })
