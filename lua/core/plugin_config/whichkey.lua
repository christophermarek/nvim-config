local ok, wk = pcall(require, "which-key")
if not ok then
  vim.notify("which-key.nvim not installed yet -- run :PackerSync", vim.log.levels.WARN)
  return
end

wk.setup({
  preset = "modern",
  delay = 300, -- popup appears 300ms after a prefix key (e.g. <Space>, g, ])
})

-- Label leader groups so the popup reads nicely
wk.add({
  { "<leader>a", group = "AI / Claude" },
  { "<leader>c", group = "Code (LSP)" },
  { "<leader>f", group = "Find (Telescope)" },
  { "<leader>g", group = "Git" },
  { "<leader>r", group = "Rename" },
  { "<leader>u", group = "UI toggles" },
  { "<leader>x", group = "Diagnostics (Trouble)" },
})

-- Keybinding reference
vim.keymap.set("n", "<leader>?", function() wk.show({ global = true }) end,
  { desc = "Show ALL keybindings (which-key)" })
vim.keymap.set("n", "<leader>fk", function() require("telescope.builtin").keymaps() end,
  { desc = "Search keybindings" })
vim.keymap.set("n", "<leader>fc", function() require("telescope.builtin").commands() end,
  { desc = "Search : commands" })
