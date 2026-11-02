local ok, noice = pcall(require, "noice")
if not ok then
  vim.notify("noice.nvim not installed yet -- run :PackerSync", vim.log.levels.WARN)
  return
end

-- Typing `:`, `/` or `?` opens a popup in the middle of the screen instead of
-- the tiny line at the bottom. Messages still go through snacks' notifier.
noice.setup({
  cmdline = { view = "cmdline_popup" },
  messages = { enabled = true },
  notify = { enabled = false }, -- snacks.notifier owns vim.notify
  lsp = {
    override = {
      ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
      ["vim.lsp.util.stylize_markdown"] = true,
      ["cmp.entry.get_documentation"] = true,
    },
  },
  presets = {
    bottom_search = false,
    command_palette = true, -- cmdline and its completion menu stacked together
    long_message_to_split = true,
    lsp_doc_border = true,
  },
})
