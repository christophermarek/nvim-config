-- Startup layout:  [ Claude chat ] [ editor ] [ nvim-tree ]  (hub: <leader>ah)
-- Only for a plain `nvim` or `nvim <dir>`: not `nvim file.txt`, `git commit`,
-- `cmd | nvim -`, `nvim -S session`, `nvim -d a b`, man pages, etc.
local group = vim.api.nvim_create_augroup("StartupLayout", { clear = true })
local read_stdin = false
vim.api.nvim_create_autocmd("StdinReadPre", { group = group, callback = function() read_stdin = true end })

local function wanted()
  if #vim.api.nvim_list_uis() == 0 or read_stdin then return false end
  for _, a in ipairs(vim.v.argv) do
    if a:sub(1, 1) == "+" or vim.tbl_contains({ "-S", "-q", "-d", "-c", "-R", "-M", "-" }, a) then
      return false
    end
  end
  local argv = vim.fn.argv()
  if #argv > 1 then return false end
  if #argv == 1 then return vim.fn.isdirectory(argv[1]) == 1 end
  return vim.api.nvim_buf_get_name(0) == "" and vim.bo.filetype == ""
end

vim.api.nvim_create_autocmd("VimEnter", {
  group = group,
  nested = true, -- let the terminal's TermOpen/BufEnter setup run
  callback = function()
    if not wanted() then return end
    local argv = vim.fn.argv()
    if #argv == 1 then
      -- `nvim .`: cd into it and swap the directory buffer for an empty one
      local dir_buf = vim.api.nvim_get_current_buf()
      vim.cmd.cd(vim.fn.fnameescape(argv[1]))
      vim.cmd("enew")
      pcall(vim.api.nvim_buf_delete, dir_buf, { force = true })
    end

    local editor = vim.api.nvim_get_current_win()
    require("nvim-tree.api").tree.open()
    vim.api.nvim_set_current_win(editor)
    -- opens a chat (and its list) without moving the cursor out of the editor
    require("claudecode.terminal").ensure_visible()
  end,
})
