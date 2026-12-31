local keymap = vim.keymap.set

-- Save / quit
keymap("n", "<leader>w", "<cmd>w<CR>", { desc = "Save file" })
keymap("n", "<leader>wq", "<cmd>wq<CR>", { desc = "Save and quit" })
keymap("n", "<leader>qq", "<cmd>qall<CR>", { desc = "Quit all" })

-- Netrw
keymap("n", "<leader>e", "<cmd>Ex<CR>", { desc = "Open file explorer" })

-- Clipboard
keymap("v", "p", '"_dP', { desc = "Paste without overwriting register" })
keymap("n", "<leader>p", '"+p', { desc = "Paste from clipboard" })
keymap("n", "<leader>y", '"+y', { desc = "Yank to clipboard" })
keymap({ "n", "v" }, "<leader>d", '"_d', { desc = "Delete without yanking" })

-- Search / navigation
keymap("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })
keymap("i", "jj", "<Esc>", { desc = "Exit insert mode" })
keymap("i", "<C-c>", "<Esc>", { desc = "Exit insert mode (Ctrl-C)" })
keymap("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move highlighted lines up" })
keymap("v", "K", ":m '>-2<CR>gv=gv", { desc = "Move highlighted lines down" })

keymap("n", "<C-d>", "<C-d>zz", { desc = "Scroll down, keep cursor centered" })
keymap("n", "<C-u>", "<C-u>zz", { desc = "Scroll up, keep cursor centered" })
keymap("n", "n", "nzzzv", { desc = "Next search result, centered" })
keymap("n", "N", "Nzzzv", { desc = "Previous search result, centered" })

-- Join lines without moving cursor
keymap("n", "J", "mzJ`z", { desc = "Join lines, keep cursor" })

-- Visual line move
keymap("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
keymap("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Quickfix / location list
keymap("n", "<leader>lq", vim.diagnostic.setloclist, { desc = "Open diagnostic quickfix list" })
keymap("n", "<leader>co", ":copen<CR>", { silent = true, desc = "Quickfix open" })
keymap("n", "<leader>cl", ":cclose<CR>", { silent = true, desc = "Quickfix close" })
keymap("n", "<leader>cn", ":cnext<CR>zz", { desc = "Quickfix next" })
keymap("n", "<leader>cp", ":cprev<CR>zz", { desc = "Quickfix prev" })
keymap("n", "<C-j>", "<cmd>cnext<CR>zz", { desc = "Quickfix next" })
keymap("n", "<C-k>", "<cmd>cprev<CR>zz", { desc = "Quickfix prev" })
keymap("n", "<leader>k", "<cmd>lnext<CR>zz", { desc = "Location list next" })
keymap("n", "<leader>j", "<cmd>lprev<CR>zz", { desc = "Location list prev" })

-- Replace word under cursor (on line)
keymap("n", "<leader>s", [[:s/\<<C-r><C-w>\>//gI<Left><Left><Left>]], { desc = "Replace word under cursor" })

-- Make executable
keymap("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true, desc = "Make file executable" })

-- Source current file
keymap("n", "<leader><leader>", function()
	vim.cmd("so")
end, { desc = "Source current file" })

-- Reload nvim config
keymap("n", "<leader>rl", "<cmd>source ~/.config/nvim/init.lua<cr>", { desc = "Reload config" })

-- Make in cwd
keymap("n", "<leader>cm", "<cmd>make<CR>", { desc = "Run make" })

-- LSP health
keymap("n", "<leader>li", ":checkhealth vim.lsp<CR>", { desc = "LSP health" })

-- Disable Ex mode
keymap("n", "Q", "<nop>", { desc = "Disable Ex mode" })

-- Compile + run (C/C++ etc.), errors into quickfix, remembers last command
keymap("n", "<leader>cc", function()
	vim.cmd.write()
	local exe = vim.fn.expand("%:.:r")
	local src = vim.fn.expand("%:.")
	local default = vim.g.last_compile_cmd or string.format("gcc -Wall -o %s %s", exe, src)

	local cmd = vim.fn.input({ prompt = "Compile: ", default = default, cancelreturn = vim.NIL })
	if cmd == vim.NIL or cmd == "" then
		return
	end
	vim.g.last_compile_cmd = cmd

	local output = vim.fn.systemlist(cmd)
	if vim.v.shell_error ~= 0 then
		vim.fn.setqflist({}, " ", { title = cmd, lines = output, efm = vim.o.errorformat })
		vim.cmd.copen()
		return
	end

	local run_default = vim.g.last_run_cmd or ("./" .. exe)
	local run = vim.fn.input({ prompt = "Run: ", default = run_default, cancelreturn = vim.NIL })
	if run == vim.NIL or run == "" then
		return
	end
	vim.g.last_run_cmd = run

	vim.cmd("botright 15split | terminal " .. run)
	vim.cmd.startinsert()
end, { desc = "Compile + run (qflist on error)" })

-- Terminal mode exit
keymap("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
