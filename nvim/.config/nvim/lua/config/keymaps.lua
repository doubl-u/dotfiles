-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Normal Mode: Yank the entire file using the command line
vim.keymap.set("n", "<C-b>", "<cmd>%y<cr>", { desc = "Yank entire file" })

-- Visual Mode: Paste over selection without overwriting the clipboard
vim.keymap.set("v", "P", '"_dP', { desc = "Greatest paste (void register)" })

-- Keeps search matches centered
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search match (centered)" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Prev search match (centered)" })

-- Keeps cursor in the middle of the screen when skipping pages
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Scroll down half-page (centered)" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Scroll up half-page (centered)" })

-- Delete a single character without copying it
vim.keymap.set("n", "x", '"_x', { desc = "Delete character without copying" })

-- Change text without copying the replaced text
vim.keymap.set({ "n", "v" }, "c", '"_c', { desc = "Change text without copying" })

-- Cycle through open buffers using Tab and Shift+Tab
--vim.keymap.set("n", "<Tab>", "<cmd>bnext<cr>", { desc = "Next buffer tab" })
--vim.keymap.set("n", "<S-Tab>", "<cmd>bprevious<cr>", { desc = "Previous buffer tab" })

-- Move the current buffer tab left or right visually
vim.keymap.set("n", "<leader>bh", "<cmd>BufferLineMovePrev<cr>", { desc = "Move buffer left" })
vim.keymap.set("n", "<leader>bl", "<cmd>BufferLineMoveNext<cr>", { desc = "Move buffer right" })

-- Open Yanky History using the direct plugin command you found
vim.keymap.set({ "n", "x" }, "<leader>y", "<cmd>YankyRingHistory<cr>", { desc = "Yanky Clipboard History" })

-- Wipe ALL marks in the current file instantly
vim.keymap.set("n", "<leader>dm", "<cmd>delmarks!<cr>", { desc = "Delete all marks in file" })

-- Cycle yank history using Ctrl + n and Ctrl + p
vim.keymap.set("n", "<C-n>", "<Plug>(YankyCycleForward)", { desc = "Cycle Yank History Forward" })
vim.keymap.set("n", "<C-p>", "<Plug>(YankyCycleBackward)", { desc = "Cycle Yank History Backward" })
-- Reset the clipboard history instantly
vim.keymap.set("n", "<leader>dy", "<cmd>YankyClearHistory<cr>", { desc = "Clear Yanky History" })

-- Toggle true/false with Ctrl + Z in Normal Mode (Preserving Cursor Position)
vim.keymap.set("n", "<C-z>", function()
  -- 1. Get the current active window handle
  local win = vim.api.nvim_get_current_win()
  -- 2. Capture the exact {row, col} coordinates of the cursor right now
  local cursor_pos = vim.api.nvim_win_get_cursor(win)
  local line = vim.api.nvim_get_current_line()
  -- 3. Execute the text swap
  if line:find("true") then
    vim.cmd("s/true/false/g")
    vim.notify("Changed to false", vim.log.levels.INFO)
  elseif line:find("false") then
    vim.cmd("s/false/true/g")
    vim.notify("Changed to true", vim.log.levels.INFO)
  else
    vim.notify("No boolean found on this line!", vim.log.levels.WARN)
    return -- Exit early so we don't flash search highlights unnecessarily
  end
  --4. Put the cursor back where it started
  vim.api.nvim_win_set_cursor(win, cursor_pos)
  -- 5. Clear search highlight left over from substitution
  vim.cmd("noh")
end, { desc = "Toggle Boolean true/false" })
