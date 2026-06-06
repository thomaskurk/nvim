return {
	{
		"linux-cultist/venv-selector.nvim",
		ft = "python",
		dependencies = { "neovim/nvim-lspconfig" },
		opts = {
			search = "fd",
			auto_refresh = false,
		},
		keys = {
			{ "<leader>cv", "<cmd>VenvSelect<CR>", desc = "Select VirtualEnv" },
		},
	},
	{
		"mfussenegger/nvim-dap-python",
		ft = "python",
		dependencies = { "mfussenegger/nvim-dap" },
		config = function()
			local path = require("mason-registry").get_package("debugpy"):get_install_path()
			require("dap-python").setup(path .. "/venv/bin/python")
		end,
	},
}
