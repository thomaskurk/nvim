return {
	{
		"ojroques/vim-oscyank",
		cmd = { "OSCYank", "OSCYankReg" },
		keys = {
			{ "<leader>O", "OSCYankOperator", mode = "n", desc = "OSC52 yank operator" },
			{ "<leader>O", "OSCYankVisual", mode = "v", desc = "OSC52 yank selection" },
		},
		init = function()
			vim.g.oscyank_term = "default" -- change to "tmux" if you ever run nvim inside tmux
		end,
	},
}
