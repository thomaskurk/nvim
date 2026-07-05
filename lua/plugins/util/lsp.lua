return {
	{
		"williamboman/mason.nvim",
		cmd = "Mason",
		build = ":MasonUpdate",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = { "williamboman/mason.nvim" },
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = {
					"lua_ls",
					"pyright",
					"ruff",
				},

				automatic_installation = true,
			})
		end,
	},
	{
		"neovim/nvim-lspconfig",
		dependencies = { "williamboman/mason-lspconfig.nvim" },
		config = function()
			local border = {
				{ "╭", "FloatBorder" },
				{ "─", "FloatBorder" },
				{ "╮", "FloatBorder" },
				{ "│", "FloatBorder" },
				{ "╯", "FloatBorder" },
				{ "─", "FloatBorder" },
				{ "╰", "FloatBorder" },
				{ "│", "FloatBorder" },
			}

			local orig_hover = vim.lsp.buf.hover
			vim.lsp.buf.hover = function(opts)
				opts = opts or {}
				opts.border = border
				return orig_hover(opts)
			end

			local orig_signature = vim.lsp.buf.signature_help
			vim.lsp.buf.signature_help = function(opts)
				opts = opts or {}
				opts.border = border
				return orig_signature(opts)
			end

			vim.lsp.config.lua_ls = {
				cmd = { "lua-language-server" },
				filetypes = { "lua" },
				root_markers = { ".luarc.json", ".luarc.jsonc", ".luacheckrc", ".git" },
				settings = {
					Lua = {
						runtime = { version = "LuaJIT" },
						diagnostics = { globals = { "vim" } },
						workspace = {
							library = vim.api.nvim_get_runtime_file("", true),
							checkThirdParty = false,
						},
						telemetry = { enable = false },
					},
				},
			}

		--	vim.lsp.config.qmlls = {
		--		cmd = { "qmlls" },
		--		filetypes = { "qml" },
		--		root_markers = { ".git", "CMakeLists.txt", "*.qmlproject" },
		--		settings = {
		--			qt = {
		--				diagnostics = {
		--					unknownProperty = false,
		--					missingImport = false,
		--					unqualifiedAccess = false,
		--				},
		--			},
		--		},
		--		-- Alternative way to disable diagnostics
		--		flags = {
		--			debounce_text_changes = 150,
		--		},
		--		-- Use LspAttach to disable diagnostics for qml buffers
		--		on_attach = function(client, bufnr)
		--			vim.diagnostic.disable(bufnr)
		--		end,
		--	}

			vim.lsp.config.pyright = {
				cmd = { "pyright-langserver", "--stdio" },
				filetypes = { "python" },
				root_markers = { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".git" },
				settings = {
					python = {
						analysis = {
							typeCheckingMode = "basic",
							autoSearchPaths = true,
							useLibraryCodeForTypes = true,
						},
					},
				},
			}

			vim.lsp.config.ruff = {
				cmd = { "ruff", "server" },
				filetypes = { "python" },
				root_markers = { "pyproject.toml", "ruff.toml", ".git" },
				settings = {
					ruff = {
						-- Enable ruff format
						format = true,
					},
				},
			}

			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("UserLspConfig", {}),
				callback = function(ev)
					local opts = { buffer = ev.buf }
					vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
					vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
					vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
					vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
					vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
					vim.keymap.set("n", "<leader>cf", function()
						vim.lsp.buf.format({ async = true })
					end, opts)
				end,
			})

			vim.lsp.enable("lua_ls", "pyright", "ruff")

			vim.diagnostic.config({
				virtual_lines = false,
				virtual_text = { prefix = "●", spacing = 4 },
				signs = true,
				underline = { severity = { min = vim.diagnostic.severity.WARN } },
				update_in_insert = false,
				severity_sort = true,
				float = {
					border = "rounded",
					source = "if_many",
					header = "",
					prefix = "",
				},
			})
		end,
	},
}
