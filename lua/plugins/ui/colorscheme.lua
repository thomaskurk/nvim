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
return {
	{
		"everviolet/nvim",
		name = "evergarden",
		lazy = false,
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("evergarden-winter")

			local function apply_transparency()
				vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
				vim.api.nvim_set_hl(0, "NormalNC", { bg = "NONE" })

				local line_nr_hl = vim.api.nvim_get_hl(0, { name = "LineNr" })
				vim.api.nvim_set_hl(0, "LineNr", {
					bg = "NONE",
					fg = "#525252",
					bold = true,
				})

				local cursor_line_nr_hl = vim.api.nvim_get_hl(0, { name = "CursorLineNr" })
				vim.api.nvim_set_hl(0, "CursorLineNr", {
					bg = "NONE",
					fg = cursor_line_nr_hl and cursor_line_nr_hl.fg,
					bold = true,
				})

				vim.api.nvim_set_hl(0, "SignColumn", { bg = "NONE" })

				vim.api.nvim_set_hl(0, "StatusLine", { bg = "NONE" })
				vim.api.nvim_set_hl(0, "StatusLineNC", { bg = "NONE" })

				vim.api.nvim_set_hl(0, "TabLine", { bg = "NONE" })
				vim.api.nvim_set_hl(0, "TabLineFill", { bg = "NONE" })
				vim.api.nvim_set_hl(0, "TabLineSel", { bg = "NONE" })

				vim.api.nvim_set_hl(0, "SnacksDashboard", { bg = "NONE" })
				vim.api.nvim_set_hl(0, "SnacksDashboardTitle", { bg = "NONE" })
				vim.api.nvim_set_hl(0, "SnacksDashboardIcon", { bg = "NONE" })
				vim.api.nvim_set_hl(0, "SnacksDashboardDesc", { bg = "NONE" })
				vim.api.nvim_set_hl(0, "SnacksDashboardKey", { bg = "NONE" })

				vim.api.nvim_set_hl(0, "VertSplit", { bg = "NONE" })

				vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "NONE" })

				vim.api.nvim_set_hl(0, "Folded", { bg = "NONE" })
				vim.api.nvim_set_hl(0, "FoldColumn", { bg = "NONE" })

				vim.api.nvim_set_hl(0, "MsgArea", { bg = "NONE" })
				vim.api.nvim_set_hl(0, "MsgSeparator", { bg = "NONE" })
			end

			apply_transparency()

			vim.api.nvim_set_hl(0, "SnacksNormal", {})
			vim.api.nvim_set_hl(0, "SnacksIndent", {})
			vim.api.nvim_set_hl(0, "SnacksScope", {})

			vim.api.nvim_create_autocmd("ColorScheme", {
				callback = apply_transparency,
			})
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
