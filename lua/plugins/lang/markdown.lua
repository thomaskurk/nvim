return {
	{
		"iamcco/markdown-preview.nvim",
		ft = "markdown",
		build = "cd app && yarn install",
		init = function()
			vim.g.mkdp_auto_start = 0
			vim.g.mkdp_auto_close = 1
		end,
		keys = {
			{ "<leader>mp", "<cmd>MarkdownPreview<CR>", desc = "Preview Markdown" },
			{ "<leader>ms", "<cmd>MarkdownPreviewStop<CR>", desc = "Stop Preview" },
		},
	},
}
