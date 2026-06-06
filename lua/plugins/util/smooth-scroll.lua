return {
	{
		"declancm/cinnamon.nvim",
		event = "VeryLazy",
		opts = {
			scroll = {
				enabled = true,
			},
		},
		keys = {
			{ "<C-u>", "<cmd>Cinnamon scroll<C-u><CR>", desc = "Scroll Up", mode = { "n", "x" } },
			{ "<C-d>", "<cmd>Cinnamon scroll<C-d><CR>", desc = "Scroll Down", mode = { "n", "x" } },
			{ "<C-b>", "<cmd>Cinnamon scroll<C-b><CR>", desc = "Page Up", mode = { "n", "x" } },
			{ "<C-f>", "<cmd>Cinnamon scroll<C-f><CR>", desc = "Page Down", mode = { "n", "x" } },
		},
	},
}
