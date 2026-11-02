local builtin = require('telescope.builtin')

vim.keymap.set('n', '<c-p>', builtin.find_files, { desc = 'Find files' })
vim.keymap.set('n', '<Space><Space>', builtin.oldfiles, { desc = 'Recent files' })
vim.keymap.set('n', '<Space>fg', builtin.live_grep, { desc = 'Grep in project' })
vim.keymap.set('n', '<Space>fh', builtin.help_tags, { desc = 'Search :help' })
