return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		preset = "helix",
		icons = {
			breadcrumb = "»",
			separator = "➜",
			group = "+",
		},
		win = {
			border = "rounded",
			padding = { 2, 2 },
			title = true,
			title_pos = "center",
		},
		layout = {
			height = { min = 25, max = 100 },
			width = { min = 20, max = 50 },
			spacing = 4,
			align = "center",
		},
	},
	config = function(_, opts)
		local wk = require("which-key")
		wk.setup(opts)

		wk.add({
			{ "<leader>f", group = "Find" },
			{ "<leader>g", group = "Git" },
			{ "<leader>c", group = "Code" },

			{ "<leader>ff", desc = "Find files" },
			{ "<leader>fr", desc = "Recent files" },
			{ "<leader>fs", desc = "Live grep" },
			{ "<leader>fc", desc = "Find word under cursor" },
			{ "<leader>fb", desc = "Find buffers" },
			{ "<leader>fh", desc = "Help tags" },
			{ "<leader>cf", desc = "Format code" },
			{ "<leader>gg", desc = "LazyGit" },
			{ "<leader>gs", desc = "Git status" },
			{ "gd", desc = "Go to definition" },
			{ "gr", desc = "Find references" },
			{ "K", desc = "Hover documentation" },
			{ "<leader>ca", desc = "Code action" },
			{ "<leader>rn", desc = "Rename symbol" },
			{ "<leader>e", desc = "Toggle file explorer" },
			{ "<leader>o", desc = "Focus file explorer" },
			{ "<leader>w", desc = "Save file" },
			{ "<leader>q", desc = "Quit" },
			{ "<leader>p", desc = "Paste from clipboard" },
			{ "<leader>y", desc = "Yank to clipboard" },
		})
	end,
}
