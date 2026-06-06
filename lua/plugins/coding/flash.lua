return {
	"folke/flash.nvim",
	event = "VeryLazy",
	opts = {
		search = {
			mode = "exclude",
			exclude = {
				"c",
				"!",
				".",
				"\\",
			},
		},
		label = {
			rainbow = {
				enabled = true,
				shade = 5,
			},
		},
	},
	keys = {
		{
			"s",
			mode = { "n", "x", "o" },
			function()
				require("flash").jump()
			end,
			desc = "Flash",
		},
		{
			"S",
			mode = { "n", "x", "o" },
			function()
				require("flash").treesitter()
			end,
			desc = "Flash Treesitter",
		},
	},
}
