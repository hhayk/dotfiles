-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jj", "<ESC>")

-- Press Ctrl+S to save the file
map("n", "<C-s>", ":update<CR>", { silent = true })
map("i", "<C-s>", "<Esc>:update<CR>gi", { silent = true })

map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Line Diagnostics" })

-- rust-lifetimes.nvim
map("n", "<leader>rl", ":RustLifetimesRefresh<CR>", { desc = "Refresh lifetimes" })
map("n", "<leader>rt", ":RustLifetimesToggle<CR>", { desc = "Toggle lifetimes" })

vim.keymap.set("n", "<leader>rh", function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }), { bufnr = 0 })
end, { desc = "Toggle Inlay Hints" })
