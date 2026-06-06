local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

keymap("n", "<leader>w", ":w<CR>", { desc = "Save file" })
keymap("n", "<leader>q", ":q<CR>", { desc = "Quit" })

keymap("v", "p", '"_dP', { desc = "Paste without overwriting register" })
keymap("n", "<leader>p", '"+p', { desc = "Paste from clipboard" })
keymap("n", "<leader>y", '"+y', { desc = "Yank to clipboard" })

keymap("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })
keymap("i", "jj", "<Esc>", { desc = "Exit insert mode" })

keymap("n", "<leader>fq", vim.diagnostic.setloclist, { desc = "Open diagnostic quickfix list" })
keymap("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
