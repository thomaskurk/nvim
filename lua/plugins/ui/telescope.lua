return {
	"nvim-telescope/telescope.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
	},
	keys = {
		{ "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find files" },
		{ "<leader>fr", "<cmd>Telescope oldfiles<CR>", desc = "Recent files" },
		{ "<leader>fs", "<cmd>Telescope live_grep<CR>", desc = "Live grep" },
		{ "<leader>fc", "<cmd>Telescope grep_string<CR>", desc = "Grep word under cursor" },
		{
			"<leader>fg",
			function()
				require("telescope.builtin").grep_string({ search = vim.fn.input("Grep > ") })
			end,
			desc = "Grep (prompt)",
		},
		{ "<leader>fb", "<cmd>Telescope buffers<CR>", desc = "Find buffers" },
		{ "<leader>fh", "<cmd>Telescope help_tags<CR>", desc = "Help tags" },
		{
			"<leader>fm",
			function()
				local action_set = require("telescope.actions.set")
				local action_state = require("telescope.actions.state")
				local actions = require("telescope.actions")
				local apropos = require("telescope.make_entry").gen_from_apropos({ sections = { "ALL" } })
				require("telescope.builtin").man_pages({
					sections = { "ALL" },
					entry_maker = function(line)
						local entry = apropos(line)
						if entry then
							entry.ordinal = entry.value
								.. entry.section
								.. " "
								.. entry.value
								.. "("
								.. entry.section
								.. ")"
						end
						return entry
					end,
					attach_mappings = function(prompt_bufnr)
						action_set.select:replace(function()
							local entry = action_state.get_selected_entry()
							if not entry then
								return
							end
							actions.close(prompt_bufnr)
							vim.cmd("hide Man " .. entry.section .. " " .. entry.value)
						end)
						return true
					end,
				})
			end,
			desc = "Man pages",
		},
		{
			"<leader>fi",
			function()
				require("telescope.builtin").find_files({ cwd = vim.fn.stdpath("config") })
			end,
			desc = "Find in nvim config",
		},
		{ "<leader>gc", "<cmd>Telescope git_commits<CR>", desc = "Git commits" },
		{ "<leader>gS", "<cmd>Telescope git_status<CR>", desc = "Git status" },
		{ "<leader>ld", "<cmd>Telescope lsp_document_symbols<CR>", desc = "Document symbols" },
		{ "<leader>lw", "<cmd>Telescope lsp_workspace_symbols<CR>", desc = "Workspace symbols" },
	},
	opts = function()
		local actions = require("telescope.actions")
		return {
			defaults = {
				layout_config = {
					horizontal = { preview_width = 0.6 },
				},
				border = true,
				borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
				prompt_prefix = "   ",
				selection_caret = "  ",
				entry_prefix = "  ",
				initial_mode = "insert",
				selection_strategy = "reset",
				sorting_strategy = "ascending",
				color_devicons = true,
				set_env = { ["COLORTERM"] = "truecolor" },
				mappings = {
					i = {
						["<C-k>"] = actions.move_selection_previous,
						["<C-j>"] = actions.move_selection_next,
						["<C-q>"] = actions.smart_send_to_qflist + actions.open_qflist,
					},
				},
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
		}
	end,
	config = function(_, opts)
		local telescope = require("telescope")
		telescope.setup(opts)
		pcall(telescope.load_extension, "fzf")
	end,
}
