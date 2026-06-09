return {
	{
		"mfussenegger/nvim-lint",
		event = "BufRead",
		config = function()
			local lint = require("lint")
			lint.linters_by_ft = {
				javascript = { "eslint" },
				typescript = { "eslint" },
				javascriptreact = { "eslint" },
				typescriptreact = { "eslint" },
				python = { "ruff" },
				markdown = { "markdownlint" },
				yaml = { "yamllint" },
			}

			vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
				group = vim.api.nvim_create_augroup("linter", { clear = true }),
				callback = function()
					lint.try_lint()
				end,
			})
		end,
	},
}
