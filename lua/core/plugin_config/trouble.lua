local ok, trouble = pcall(require, "trouble")
if not ok then
  vim.notify("trouble.nvim not installed yet -- run :PackerSync", vim.log.levels.WARN)
  return
end

trouble.setup({})

-- Panel listing every error/warning; <CR> on an entry jumps to it.
local map = vim.keymap.set
map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "All diagnostics (project)" })
map("n", "<leader>xb", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", { desc = "Diagnostics (this file)" })
map("n", "<leader>xs", "<cmd>Trouble symbols toggle focus=false<cr>", { desc = "Symbols outline" })
map("n", "<leader>xq", "<cmd>Trouble qflist toggle<cr>", { desc = "Quickfix list" })
