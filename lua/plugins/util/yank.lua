return {
	{
		"gbprod/yanky.nvim",
		event = "VeryLazy",
		opts = {
			ring = {
				storage = "memory",
				size = 100,
			},
			pick = {
				select = {
					action = nil, -- nil to use default picker (telescope)
				},
			},
		},
		keys = {
			{ "p", "<Plug>(YankyPutAfter)", desc = "Put after cursor" },
			{ "P", "<Plug>(YankyPutBefore)", desc = "Put before cursor" },
			{ "gp", "<Plug>(YankyGPutAfter)", desc = "Put after selection" },
			{ "gP", "<Plug>(YankyGPutBefore)", desc = "Put before selection" },
			{ "<leader>sy", "<cmd>Telescope yank_history<CR>", desc = "Yank History" },
		},
		config = function(_, opts)
			require("yanky").setup(opts)
		end,
	},
}
