return {
	"akinsho/bufferline.nvim",
	event = "VeryLazy",
	keys = {
		{ "<S-h>", "<cmd>BufferLineCyclePrev<CR>", desc = "Prev buffer" },
		{ "<S-l>", "<cmd>BufferLineCycleNext<CR>", desc = "Next buffer" },
		{ "<leader>bp", "<cmd>BufferLineTogglePin<CR>", desc = "Toggle pin" },
		{ "<leader>bP", "<cmd>BufferLineGroupClose ungrouped<CR>", desc = "Delete non-pinned buffers" },
		{ "<leader>br", "<cmd>BufferLineCloseRight<CR>", desc = "Delete buffers to the right" },
		{ "<leader>bl", "<cmd>BufferLineCloseLeft<CR>", desc = "Delete buffers to the left" },
		{ "[b", "<cmd>BufferLineCyclePrev<CR>", desc = "Prev buffer" },
		{ "]b", "<cmd>BufferLineCycleNext<CR>", desc = "Next buffer" },
	},
	opts = {
		options = {

			-- Styling
			diagnostics = "nvim_lsp",
			diagnostics_indicator = function(_, _, diag)
				local icons = {
					error = " ",
					warn = " ",
					hint = " ",
					info = " ",
				}
				local ret = (diag.error and icons.error .. diag.error .. " " or "")
					.. (diag.warning and icons.warn .. diag.warning or "")
				return vim.trim(ret)
			end,

			numbers = "ordinal", -- or buffer_id

			close_icon = "",
			pin_icon = "",

			show_buffer_close_icons = true,
			show_close_icon = true,
			show_tab_indicators = true,
			show_duplicate_prefix = true,
			show_buffer_icons = true,

			always_show_bufferline = false,

			left_trunc_marker = "",
			right_trunc_marker = "",

			separator_style = "slope", -- thin thick slant

			offsets = {
				{
					filetype = "neo-tree",
					text = "Neo-tree",
					highlight = "Directory",
					text_align = "left",
				},
				{
					filetype = "snacks_dashboard",
					text = "Dashboard",
					highlight = "Directory",
					text_align = "left",
				},
			},
		},
		highlights = {
			fill = {
				fg = { attribute = "fg", highlight = "Normal" },
				bg = { attribute = "bg", highlight = "Normal" },
			},
			background = {
				fg = { attribute = "fg", highlight = "Normal" },
				bg = { attribute = "bg", highlight = "Normal" },
			},
			tab = {
				fg = { attribute = "fg", highlight = "Normal" },
				bg = { attribute = "bg", highlight = "Normal" },
			},
			tab_selected = {
				fg = { attribute = "fg", highlight = "Normal" },
				bg = { attribute = "bg", highlight = "Normal" },
			},
			tab_close = {
				fg = { attribute = "fg", highlight = "Normal" },
				bg = { attribute = "bg", highlight = "Normal" },
			},
			close_button = {
				fg = { attribute = "fg", highlight = "Normal" },
				bg = { attribute = "bg", highlight = "Normal" },
			},
			close_button_visible = {
				fg = { attribute = "fg", highlight = "Normal" },
				bg = { attribute = "bg", highlight = "Normal" },
			},
			close_button_selected = {
				fg = { attribute = "fg", highlight = "Normal" },
				bg = { attribute = "bg", highlight = "Normal" },
			},
			indicator_selected = {
				fg = { attribute = "fg", highlight = "Normal" },
				bg = { attribute = "bg", highlight = "Normal" },
			},
		},
	},
	config = function(_, opts)
		require("bufferline").setup(opts)

		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "snacks_dashboard", "dashboard" },
			callback = function()
				vim.opt.showtabline = 0
			end,
		})

		vim.api.nvim_create_autocmd("BufWinEnter", {
			pattern = { "*" },
			callback = function()
				if vim.opt.filetype:get() ~= "snacks_dashboard" then
					vim.opt.showtabline = 2
				end
			end,
		})
	end,
}
