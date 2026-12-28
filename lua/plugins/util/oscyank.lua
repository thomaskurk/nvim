return {
	{
		"ojroques/vim-oscyank",
		cmd = { "OSCYank", "OSCYankReg" },
		keys = {
			{ "<leader>oy", "<Plug>OSCYankOperator", mode = "n", desc = "OSC52 yank operator" },
			{ "<leader>oy", "<Plug>OSCYankVisual", mode = "v", desc = "OSC52 yank selection" },
		},
		init = function()
			vim.g.oscyank_term = "default" -- change to "tmux" if you ever run nvim inside tmux
		end,
	},
}
