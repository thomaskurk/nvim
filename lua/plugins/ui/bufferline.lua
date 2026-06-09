return {
	"akinsho/bufferline.nvim",
	event = "VeryLazy",
	keys = {
		{ "<S-h>", "<cmd>BufferLineCyclePrev<CR>", desc = "Prev buffer" },
		{ "<S-l>", "<cmd>BufferLineCycleNext<CR>", desc = "Next buffer" },
		-- ... (your other keys like toggle pin, etc. can stay) ...
	},
	opts = {
		options = {
			-- 1. FIX FOR THE ANNOYING "//" SEPARATORS
			-- Setting the style to "slant" or "slope" uses a single character.
			-- Setting it to "thin" or "thick" might introduce the unwanted '|' or '//'.
			separator_style = "slant", -- Try "slant", "slope", "thick", or "thin"

			-- 3. FIX FOR TELLING WHICH TAB IS ACTIVE (Make it BOLD and UNDERLINE)
			-- We enable the underline indicator, which is a classic way to show the active tab.
			indicator = {
				style = "underline", -- This adds a line under the active buffer name.
				icon = "▎", -- This icon is used only if style is 'icon'.
			},

			-- General appearance
			always_show_bufferline = false,
			diagnostics = "nvim_lsp",
			numbers = "ordinal",
			show_buffer_close_icons = true,
			show_close_icon = true,
			show_buffer_icons = true,
			left_trunc_marker = " ",
			right_trunc_marker = " ",

			-- 2. FIX FOR THE BOTTOM BORDER
			-- The bottom border is often controlled by your theme's 'WinSeparator'.
			-- However, Bufferline has a dedicated 'indicator' that can be styled to look like a bottom border.
			-- We'll enhance the 'indicator_selected' highlight for a stronger visual cue.
		},
		-- You can also customize the highlights for an even stronger "bottom border" effect.
		highlights = {
			-- This makes the selected tab indicator (the underline) thicker and more prominent.
			indicator_selected = {
				fg = { attribute = "fg", highlight = "Special" },
				bg = { attribute = "bg", highlight = "Normal" },
				sp = "#cdcdcd", -- Set a specific color for the underline (adjust to your theme)
				underline = true,
				gui = "bold", -- Makes the underline thicker in some terminals
			},
			-- Make the selected tab name bold and a different color for clarity.
			buffer_selected = {
				bold = true,
				italic = false,
				fg = { attribute = "fg", highlight = "Normal" },
				bg = { attribute = "bg", highlight = "Normal" },
			},
		},
	},
	config = function(_, opts)
		require("bufferline").setup(opts)
		-- Your existing autocmds to hide/show on dashboard can stay.
	end,
}
