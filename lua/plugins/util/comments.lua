return {
	{
		"folke/todo-comments.nvim",
		event = "BufRead",
		opts = {
			signs = true,
			keywords = {
				FIX = { icon = " ", color = "error", alt = { "FIXME", "BUG", "FIXIT" } },
				TODO = { icon = " ", color = "info" },
				HACK = { icon = " ", color = "warning" },
				WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
				PERF = { icon = "󰑭 ", color = "default", alt = { "OPTIM", "PERFORMANCE" } },
				NOTE = { icon = "󰨞 ", color = "hint", alt = { "INFO" } },
				TEST = { icon = "󰙨 ", color = "test", alt = { "TESTING" } },
			},
		},
		keys = {
			{ "<leader>st", "<cmd>TodoTelescope<CR>", desc = "Find TODOs" },
		},
	},
}
