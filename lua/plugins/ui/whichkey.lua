return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		preset = "helix",
		icons = {
			breadcrumb = "»",
			separator = "➜",
			group = "▸",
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
			-- Groups
			{ "<leader>c", group = "Code" },
			{ "<leader>f", group = "Find" },
			{ "<leader>g", group = "Git" },
			{ "<leader>l", group = "LSP" },
			{ "<leader>q", group = "Quit" },
			{ "<leader>r", group = "Reload" },
			{ "<leader>t", group = "Terminal / Context" },

			-- Top-level leaves
			{ "<leader>a", desc = "Harpoon add file" },
			{ "<leader>d", desc = "Delete without yanking" },
			{ "<leader>e", desc = "Open file explorer" },
			{ "<leader>j", desc = "Location list previous" },
			{ "<leader>k", desc = "Location list next" },
			{ "<leader>p", desc = "Paste from clipboard" },
			{ "<leader>s", desc = "Replace word under cursor" },
			{ "<leader>u", desc = "Toggle Undotree" },
			{ "<leader>w", desc = "Save file" },
			{ "<leader>x", desc = "Make file executable" },
			{ "<leader>y", desc = "Yank to clipboard" },
			{ "<leader>O", desc = "OSC52 yank" },
			{ "<leader>Y", desc = "Yank history" },

			-- Code
			{ "<leader>ca", desc = "Code action" },
			{ "<leader>cc", desc = "Compile + run" },
			{ "<leader>cf", desc = "Format buffer (LSP)" },
			{ "<leader>cF", desc = "Format buffer (conform)" },
			{ "<leader>cm", desc = "Run make" },
			{ "<leader>co", desc = "Quickfix open" },
			{ "<leader>cl", desc = "Quickfix close" },
			{ "<leader>cn", desc = "Quickfix next" },
			{ "<leader>cp", desc = "Quickfix previous" },
			{ "<leader>cr", desc = "Rename symbol" },
			{ "<leader>cD", desc = "Generate doc comment" },

			-- Find
			{ "<leader>ff", desc = "Find files" },
			{ "<leader>fr", desc = "Recent files" },
			{ "<leader>fs", desc = "Live grep" },
			{ "<leader>fc", desc = "Grep word under cursor" },
			{ "<leader>fg", desc = "Grep (prompt)" },
			{ "<leader>fb", desc = "Buffers" },
			{ "<leader>fh", desc = "Help tags" },
			{ "<leader>fm", desc = "Man pages" },
			{ "<leader>fi", desc = "Find in Neovim config" },
			{ "<leader>ft", desc = "Find TODOs" },

			-- Git
			{ "<leader>gg", desc = "LazyGit" },
			{ "<leader>gc", desc = "Git commits" },
			{ "<leader>gS", desc = "Git status (Telescope)" },
			{ "<leader>gs", desc = "Fugitive status" },
			{ "<leader>gd", desc = "Fugitive diff split" },
			{ "<leader>gb", desc = "Fugitive blame" },
			{ "<leader>gl", desc = "Fugitive log" },

			-- LSP
			{ "<leader>li", desc = "LSP health" },
			{ "<leader>ld", desc = "Document symbols" },
			{ "<leader>lw", desc = "Workspace symbols" },
			{ "<leader>lq", desc = "Diagnostics to location list" },

			-- Quit
			{ "<leader>qq", desc = "Quit all" },
			{ "<leader>qw", desc = "Save and quit" },

			-- Reload
			{ "<leader>rl", desc = "Reload config" },

			-- Terminal / Context
			{ "<leader>tt", desc = "Toggle floating terminal" },
			{ "<leader>th", desc = "Hide context header" },
			{ "<leader>tu", desc = "Show context header" },
		})
	end,
}
