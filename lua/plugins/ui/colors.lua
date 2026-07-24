--[[
-------- Green
everviolet/nvim | evergarden - winter fall spring summer
jpwol/thorn.nvim
mhersson/everforest-dark-nvim | everforest
xero/miasma.nvim | miasma
Everblush/nvim | everblush
-------- Purple / Pink
folke/tokyonight.nvim | tokyonight - moon storm night day
rose-pine/neovim | default moon dawn
catppuccin/nvim | latte frappe macchiato mocha
-------- Brown
savq/melange-nvim | melange
ellisonleao/gruvbox.nvim
sainnhe/gruvbox-material
-------- Classic
rebelot/kanagawa.nvim | dragon wave lotus
Mofiqul/vscode.nvim | dark light
shaunsingh/nord.nvim | nord
--]]
local function apply_transparency()
	vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
	vim.api.nvim_set_hl(0, "LineNr", { fg = "#525252", bold = true })
	vim.api.nvim_set_hl(0, "CursorLineNr", { bold = true })
	vim.api.nvim_set_hl(0, "MsgArea", { bg = "none" })
	vim.api.nvim_set_hl(0, "StatusLine", { bg = "none" })
	vim.api.nvim_set_hl(0, "StatusLineNC", { bg = "none" })
	vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
end
return {
	{
		"shaunsingh/nord.nvim",
		config = function()
			vim.cmd.colorscheme("nord")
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
