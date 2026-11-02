local ensure_packer = function()
  local fn = vim.fn
  local install_path = fn.stdpath('data') .. '/site/pack/packer/start/packer.nvim'
  if fn.empty(fn.glob(install_path)) > 0 then
    fn.system({ 'git', 'clone', '--depth', '1', 'https://github.com/wbthomason/packer.nvim', install_path })
    vim.cmd [[packadd packer.nvim]]
    return true
  end
  return false
end

local packer_bootstrap = ensure_packer()

return require('packer').startup(function(use)
  use 'wbthomason/packer.nvim'
  use 'L3MON4D3/LuaSnip'
  use 'nvim-tree/nvim-tree.lua'
  use 'nvim-tree/nvim-web-devicons'
  use 'nvim-lualine/lualine.nvim'
  use { 'nvim-treesitter/nvim-treesitter', run = ':TSUpdate' }
  use 'hrsh7th/nvim-cmp'
  use 'hrsh7th/cmp-nvim-lsp'
  use 'hrsh7th/cmp-buffer'
  use 'hrsh7th/cmp-path'
  use 'saadparwaiz1/cmp_luasnip'
  use {
    "mason-org/mason.nvim",
    "mason-org/mason-lspconfig.nvim",
    "neovim/nvim-lspconfig",
  }
  use {
    'nvim-telescope/telescope.nvim',
    tag = 'v0.2.2',
    requires = { { 'nvim-lua/plenary.nvim' } }
  }
  use({ 'projekt0n/github-nvim-theme' })
  use 'miikanissi/modus-themes.nvim'
  use {
    'folke/noice.nvim',
    requires = { 'MunifTanjim/nui.nvim' },
  }
  use 'lervag/vimtex'
  use {
    'coder/claudecode.nvim',
    requires = { 'folke/snacks.nvim' },
  }
  use '~/Desktop/other/claude-hub.nvim' -- our own: chats hub + tab per project
  use 'folke/which-key.nvim'
  use 'lewis6991/gitsigns.nvim'
  use 'stevearc/conform.nvim'
  use 'folke/trouble.nvim'
  use 'folke/flash.nvim'

  -- Automatically set up your configuration after cloning packer.nvim
  -- Put this at the end after all plugins
  if packer_bootstrap then
    require('packer').sync()
  end
end)
