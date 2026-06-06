return {
	"nvim-telescope/telescope.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },
	keys = {
		{ "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find files" },
		{ "<leader>fr", "<cmd>Telescope oldfiles<CR>", desc = "Recent files" },
		{ "<leader>fs", "<cmd>Telescope live_grep<CR>", desc = "Live grep" },
		{ "<leader>fc", "<cmd>Telescope grep_string<CR>", desc = "Find word under cursor" },
		{ "<leader>fb", "<cmd>Telescope buffers<CR>", desc = "Find buffers" },
		{ "<leader>fh", "<cmd>Telescope help_tags<CR>", desc = "Help tags" },
		{ "<leader>gc", "<cmd>Telescope git_commits<CR>", desc = "Git commits" },
		{ "<leader>gs", "<cmd>Telescope git_status<CR>", desc = "Git status" },
		{ "gd", "<cmd>Telescope lsp_definitions<CR>", desc = "Go to definition" },
		{ "gr", "<cmd>Telescope lsp_references<CR>", desc = "References" },
		{ "gi", "<cmd>Telescope lsp_implementations<CR>", desc = "Implementations" },
		{ "<leader>ds", "<cmd>Telescope lsp_document_symbols<CR>", desc = "Document symbols" },
		{ "<leader>ws", "<cmd>Telescope lsp_workspace_symbols<CR>", desc = "Workspace symbols" },
	},
	opts = {
		defaults = {
			layout_config = {
				horizontal = { preview_width = 0.6 },
			},
			border = true,
			borderchars = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
			prompt_prefix = "   ",
			selection_caret = "  ",
			entry_prefix = "  ",
			initial_mode = "insert",
			selection_strategy = "reset",
			sorting_strategy = "ascending",
			color_devicons = true,
			set_env = { ["COLORTERM"] = "truecolor" },
		},
		pickers = {
			find_files = { theme = "dropdown" },
			live_grep = { theme = "dropdown" },
			buffers = { theme = "dropdown" },
		},
		extensions = {
			fzf = {
				fuzzy = true,
				override_generic_sorter = true,
				override_file_sorter = true,
				case_mode = "smart_case",
			},
		},
	},
	config = function(_, opts)
		local telescope = require("telescope")
		telescope.setup(opts)
		pcall(telescope.load_extension, "fzf")
	end,
}
