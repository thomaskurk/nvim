return {
	{
		"windwp/nvim-ts-autotag",
		ft = { "javascript", "typescript", "javascriptreact", "typescriptreact", "html", "vue" },
		config = true,
	},
	{
		"mattn/emmet-vim",
		ft = { "html", "css", "javascriptreact", "typescriptreact", "vue" },
		config = function()
			vim.g.user_emmet_leader_key = "<C-y>"
		end,
	},
}
