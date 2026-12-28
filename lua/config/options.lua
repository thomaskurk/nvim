vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- line
vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.showtabline = 0
vim.g.netrw_bufsettings = "noma nomod nu nobl nowrap ro"

-- tabs = 4 spaces
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- ess.
vim.opt.showmode = false
vim.opt.breakindent = true
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.signcolumn = "yes"
vim.opt.updatetime = 100
vim.opt.timeoutlen = 300
vim.opt.ttimeoutlen = 10
vim.opt.shortmess:append("I")
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.smoothscroll = true
vim.opt.wrap = false

-- search
vim.opt.incsearch = true
vim.opt.hlsearch = true

-- history
vim.opt.history = 1000
vim.opt.undolevels = 1000

-- show invisible characters
vim.opt.list = true
vim.opt.listchars = { tab = "│ ", trail = "·", nbsp = "␣" }
vim.opt.fillchars = { eob = " " }

vim.opt.inccommand = "split"
vim.opt.cursorline = true
vim.opt.scrolloff = 15
vim.opt.sidescrolloff = 10
vim.opt.confirm = true

-- completion
vim.opt.pumheight = 10
vim.opt.pumblend = 10

-- looks
vim.opt.termguicolors = true
vim.g.autoformat = false
vim.opt.clipboard = "unnamedplus"
vim.opt.mouse = "a"

-- no swap, undos go to ~/.local/share/nvim/undodir
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("XDG_DATA_HOME") .. "/nvim/undodir"

-- brackets/parentheses
vim.opt.showmatch = true
vim.opt.matchtime = 2
vim.opt.matchpairs = "(:),{:},[:]"

vim.opt.laststatus = 3

-- Treat hyphenated words as a single word (ciw, dw, etc.)
vim.opt.iskeyword:append("-")

-- Backspace behavior
vim.opt.backspace = "indent,eol,start"

-- lsp icons
local signs = { Error = " ", Warn = " ", Hint = "󰠠 ", Info = " " }
for type, icon in pairs(signs) do
	local hl = "DiagnosticSign" .. type
	vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
end

vim.diagnostic.config({
	virtual_lines = false,
	virtual_text = { prefix = "●", spacing = 4 },
	signs = true,
	underline = { severity = { min = vim.diagnostic.severity.WARN } },
	update_in_insert = false,
	severity_sort = true,
	float = {
		border = "rounded",
		source = "if_many",
		header = "",
		prefix = "",
	},
})

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight on yanked text",
	group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
	callback = function()
		vim.hl.on_yank()
	end,
})

-- Auto-resize quickfix window to its content (capped at 30% of screen height)
vim.api.nvim_create_autocmd("FileType", {
	pattern = "qf",
	callback = function()
		local info = vim.fn.getwininfo(vim.api.nvim_get_current_win())[1]
		local n = info.loclist == 1 and #vim.fn.getloclist(0) or #vim.fn.getqflist()
		local max = math.floor(vim.o.lines * 0.3)
		vim.cmd.resize(math.max(3, math.min(n, max)))
	end,
})
