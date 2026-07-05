return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	event = "VeryLazy",
	config = function()
		require("nvim-treesitter").setup({
			ensure_installed = {
				"lua",
				"vim",
				"vimdoc",
--				"qml",
--				"qmljs",
				"python",
			},
			highlight = { enable = true },
			indent = { enable = true },
			autotage = { enable = true },
			auto_install = false,
		})
	end,
}
