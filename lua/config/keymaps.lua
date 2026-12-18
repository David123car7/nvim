local map = vim.keymap.set

map("i", "jk", "<Esc>", { desc = "Exit insert mode" })
map("n", "<leader>pv", "<cmd>Ex<CR>", { desc = "Open Netrw" })
map("i", "<C-s>", "<cmd>w<cr><Esc>gi", { desc = "Save file" }) -- normal-mode <C-s> is a LazyVim default

-- Terminal: <Esc><Esc> / jk leave terminal mode so <Esc> still works inside TUI apps
map("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })
map("t", "jk", [[<C-\><C-n>]], { desc = "Exit terminal mode" })

-- Neogen
map("n", "<leader>nf", function() require("neogen").generate() end, { silent = true, desc = "Generate annotation" })
