vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("nvim-tree").setup({
  view = {
    side = "right",
    width = 35,
  },
  -- `nvim .` is handled by the startup layout (layout.lua) instead of
  -- nvim-tree taking over the editor window.
  hijack_directories = { enable = false },
  update_focused_file = { enable = true },
  -- each project tab has its own cwd (:tcd); the tree follows it
  sync_root_with_cwd = true,
})

vim.keymap.set('n', '<c-n>', ':NvimTreeFindFileToggle<CR>', { desc = 'Toggle file tree' })
