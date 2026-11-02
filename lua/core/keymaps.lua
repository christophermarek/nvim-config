vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.opt.cursorline = true

vim.opt.number = true          -- line numbers
vim.opt.relativenumber = true  -- distance from cursor, so 5j / 3k are easy to aim
vim.opt.ignorecase = true      -- search ignores case...
vim.opt.smartcase = true       -- ...unless you type a capital
vim.opt.clipboard = 'unnamedplus' -- y / p use the system clipboard
vim.opt.undofile = true        -- undo history survives closing the file
vim.opt.scrolloff = 8          -- keep 8 lines of context above/below the cursor
vim.opt.signcolumn = 'yes'     -- git/diagnostic column always on, no text jumping
vim.opt.updatetime = 250       -- faster diagnostics/gitsigns refresh

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.shiftround = true
vim.opt.expandtab = true

vim.keymap.set('n', '<leader>h', ':nohlsearch<CR>', { desc = 'Clear search highlight' })

-- Quick window navigation: Ctrl + h/j/k/l jumps between windows without the
-- <C-w> prefix, and wraps at the edges (Ctrl-l on the far-right window goes to
-- the far-left one in the same row). Inside a Claude chat Ctrl-h/l/k do the
-- same (set in core/claude_chats.lua); other terminals such as fzf keep their
-- own Ctrl keys.
local nav = require('core.winnav')
local names = { h = 'left', j = 'lower', k = 'upper', l = 'right' }
for dir, name in pairs(names) do
  vim.keymap.set('n', '<C-' .. dir .. '>', nav(dir), { desc = 'Go to ' .. name .. ' window (wraps)' })
end
