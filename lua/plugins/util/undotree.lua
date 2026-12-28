return {
	{
		"mbbill/undotree",
		cmd = { "UndotreeToggle", "UndotreeShow", "UndotreeHide", "UndotreeFocus" },
		keys = {
			{ "<leader>u", "<cmd>UndotreeToggle<CR>", desc = "Toggle Undotree" },
		},
		init = function()
			vim.g.undotree_WindowLayout = 2
			vim.g.undotree_SplitWidth = 30
			vim.g.undotree_DiffpanelHeight = 10
			vim.g.undotree_SetFocusWhenToggle = 1
		end,
	},
}
