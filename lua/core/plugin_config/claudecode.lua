local ok, claudecode = pcall(require, "claudecode")
if not ok then
  vim.notify("claudecode.nvim not installed yet -- run :PackerSync", vim.log.levels.WARN)
  return
end

-- claude-hub (~/Desktop/other/claude-hub.nvim) runs the chats: a tab per
-- project, many chats each, and the hub page listing every chat on the machine.
local hub = require("claude-hub")
-- Launch the CLI by absolute path so it works even when Neovim starts without
-- ~/.local/bin on $PATH (GUI launch / non-interactive shell). The symlink is
-- stable across CLI auto-updates.
local claude_cmd = vim.fn.expand("~/.local/bin/claude")
hub.setup({
  claude_cmd = claude_cmd,
  width = 0.30,
  -- a new project tab gets the file tree too
  on_new_tab = function(root)
    pcall(function() require("nvim-tree.api").tree.open({ path = root }) end)
    vim.cmd("wincmd p")
  end,
})

claudecode.setup({
  terminal_cmd = claude_cmd,
  terminal = {
    split_side = "left",
    split_width_percentage = 0.30,
    provider = hub.provider,
  },
  diff_opts = {
    layout = "vertical",
    -- Each project has its own tab, so a diff gets a review tab of its own
    -- rather than landing in whichever project's editor comes first.
    open_in_new_tab = true,
  },
})

local map = vim.keymap.set

-- Core
map({ "n", "v" }, "<leader>ac", "<cmd>ClaudeCode<cr>", { desc = "Toggle Claude" })
map({ "n", "v" }, "<leader>af", "<cmd>ClaudeCodeFocus<cr>", { desc = "Focus Claude" })
map("n", "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", { desc = "Select Claude model" })

-- Chats
map("n", "<leader>ah", hub.toggle, { desc = "Chats hub (every chat, every project)" })
map("n", "<leader>al", hub.toggle, { desc = "Chats hub" })
map("n", "<leader>an", function() hub.new() end, { desc = "New chat in this project" })
map("n", "<leader>aw", function() hub.new("--worktree") end, { desc = "New chat in a git worktree" })
map("n", "<leader>a]", hub.next, { desc = "Next chat in this project" })
map("n", "<leader>a[", hub.prev, { desc = "Previous chat in this project" })
map("n", "<leader>ax", function() hub.stop() end, { desc = "Stop the chat on screen" })
map("n", "<leader>ar", "<cmd>ClaudeCode --resume<cr>", { desc = "Resume (Claude's own picker)" })
map("n", "<leader>aC", "<cmd>ClaudeCode --continue<cr>", { desc = "Continue last chat" })

-- Context: these go to the chat on screen only. (claudecode's own
-- :ClaudeCodeSend/:ClaudeCodeAdd reach EVERY connected chat.)
map("n", "<leader>ab", function() hub.mention(vim.api.nvim_buf_get_name(0)) end,
  { desc = "Add current file to Claude" })
map("v", "<leader>as", hub.mention_selection, { desc = "Send selection to Claude" })

-- In nvim-tree, <leader>as adds the file/folder under the cursor
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("ClaudeTreeAdd", { clear = true }),
  pattern = "NvimTree",
  callback = function(ev)
    map("n", "<leader>as", function()
      local node = require("nvim-tree.api").tree.get_node_under_cursor()
      if node and node.absolute_path then hub.mention(node.absolute_path) end
    end, { buffer = ev.buf, desc = "Add file to Claude" })
  end,
})

-- Quitting nvim stops every running chat (they stay resumable from the list),
-- so :qa / :wqa ask first while one is running. :qa! skips the question.
vim.api.nvim_create_user_command("ClaudeQuitAll", function(o)
  if not o.bang and hub.has_live()
    and vim.fn.confirm("Stop the running Claude chats and quit?", "&Yes\n&No", 2) ~= 1 then
    return
  end
  vim.cmd((o.args == "write" and "wall | " or "") .. "qa" .. (o.bang and "!" or ""))
end, { bang = true, nargs = "?", desc = "Quit all, confirming running Claude chats" })
vim.cmd([[
  cnoreabbrev <expr> qa  (getcmdtype() == ':' && getcmdline() ==# 'qa')  ? 'ClaudeQuitAll' : 'qa'
  cnoreabbrev <expr> qall (getcmdtype() == ':' && getcmdline() ==# 'qall') ? 'ClaudeQuitAll' : 'qall'
  cnoreabbrev <expr> wqa (getcmdtype() == ':' && getcmdline() ==# 'wqa') ? 'ClaudeQuitAll write' : 'wqa'
]])

-- Diff management (when Claude proposes edits)
map("n", "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", { desc = "Accept Claude diff" })
map("n", "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", { desc = "Deny Claude diff" })
