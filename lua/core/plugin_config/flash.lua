local ok, flash = pcall(require, "flash")
if not ok then
  vim.notify("flash.nvim not installed yet -- run :PackerSync", vim.log.levels.WARN)
  return
end

flash.setup({})

-- s + two letters, then the label that appears, jumps anywhere on screen.
-- S selects a whole treesitter node (function, block, argument).
vim.keymap.set({ "n", "x", "o" }, "s", flash.jump, { desc = "Flash jump" })
vim.keymap.set({ "n", "x", "o" }, "S", flash.treesitter, { desc = "Flash select node" })
vim.keymap.set("o", "r", flash.remote, { desc = "Flash remote (e.g. yr...)" })
