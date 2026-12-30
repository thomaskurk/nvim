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
				"c",
				"rust",
				"go",
				"java",
				"python",
				"nix",
			},
			highlight = { enable = true },
			indent = { enable = true },
			autotag = { enable = true },
			auto_install = false,
		})
	end,
}
