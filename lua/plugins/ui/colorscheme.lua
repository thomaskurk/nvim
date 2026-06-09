--[[
savq/melange-nvim | melange
mhersson/everforest-dark-nvim | everforest
everviolet/nvim | evergarden - winter fall spring summer
xero/miasma.nvim | miasma
Everblush/nvim | everblush
jpwol/thorn.nvim
folke/tokyonight.nvim | tokyonight - moon storm night day
ellisonleao/gruvbox.nvim
--]]
local function apply_transparency()
	vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
	vim.api.nvim_set_hl(0, "LineNr", { fg = "#525252", bold = true })
	vim.api.nvim_set_hl(0, "MsgArea", { bg = "none" })
	vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
end
return {
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("tokyonight-moon")
			apply_transparency()
		end,
	},
	{
		"brenoprata10/nvim-highlight-colors",
		opts = {
			render = "background",
			virtual_symbol_position = "inline",
			enable_named_colors = true,
			enable_tailwind = true,
		},
	},
}

--[[

--	local cursor_line_nr_hl = vim.api.nvim_get_hl(0, { name = "CursorLineNr" })
--	vim.api.nvim_set_hl(0, "CursorLineNr", {
--		bg = "none",
--		fg = cursor_line_nr_hl and cursor_line_nr_hl.fg,
--		bold = true,
--	})

SignColumn

StatusLine
StatusLineNC

TabLine
TabLineFill
TabLineSel

SnacksDashboard
SnacksDashboardTitle
SnacksDashboardIcon
SnacksDashboardDesc
SnacksDashboardKey

VertSplit

EndOfBuffer

Folded
FoldColumn

MsgArea
MsgSeparator

SnacksNormal
SnacksIndent
SnacksScope

--]]
--
