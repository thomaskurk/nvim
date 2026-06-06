return {
	{
		"stevearc/conform.nvim",
		event = "VeryLazy",
		cmd = "ConformInfo",
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				python = { "black" },
				javascript = { "prettier" },
				typescript = { "prettier" },
				javascriptreact = { "prettier" },
				typescriptreact = { "prettier" },
				json = { "prettier" },
				html = { "prettier" },
				css = { "prettier" },
				c = { "clang-format" },
				cpp = { "clang-format" },
				cs = { "clang-format" },
				qml = { "qmlformat" },
				markdown = { "prettier" },
				yaml = { "prettier" },
			},
			format = {
				lsp_fallback = false,
			},
			notify_on_error = true,
		},
		keys = {
			{
				"<leader>qf",
				function()
					require("conform").format({ async = true, lsp_fallback = false })
				end,
				mode = "n",
				desc = "Format buffer",
			},
			{
				"<leader>qf",
				function()
					local start_pos = vim.api.nvim_buf_get_mark(0, "<")
					local end_pos = vim.api.nvim_buf_get_mark(0, ">")

					vim.lsp.buf.format({
						range = {
							start = { start_pos[1] - 1, start_pos[2] },
							["end"] = { end_pos[1] - 1, end_pos[2] },
						},
					})
				end,
				mode = "v",
				desc = "Format selection (LSP)",
			},
		},
	},
}
