return {
	{
		"stevearc/conform.nvim",
		event = "VeryLazy",
		cmd = "ConformInfo",
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				json = { "prettier" },
				css = { "prettier" },
				nix = { "alejandra" },
				python = { "ruff_organize_imports", "ruff_format" },
				java = { "open_javafmt" },

				formatters = {
					open_javafmt = {
						command = "open-java-format",
						args = { "-" }, -- verify with `open-java-format --help`
						stdin = true,
					},
				},
			},
			default_format_opts = {
				lsp_format = "fallback",
			},
			format_on_save = {
				timeout_ms = 500,
				lsp_format = "fallback",
			},
			format_after_save = {
				lsp_format = "fallback",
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
