return {
	{
		"tpope/vim-fugitive",
		cmd = { "Git", "G", "Gdiffsplit", "Gread", "Gwrite", "Ggrep", "GMove", "GDelete", "GBrowse" },
		keys = {
			{ "<leader>gs", "<cmd>Git<CR>", desc = "Fugitive Git status" },
			{ "<leader>gd", "<cmd>Gdiffsplit<CR>", desc = "Fugitive diff split" },
			{ "<leader>gb", "<cmd>Git blame<CR>", desc = "Fugitive blame" },
			{ "<leader>gl", "<cmd>Git log --oneline<CR>", desc = "Fugitive log" },
		},
	},
}
