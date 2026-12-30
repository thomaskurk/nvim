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
					"jsonls",
					"cssls",
				},
				automatic_installation = true,
			})
		end,
	},
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"williamboman/mason-lspconfig.nvim",
			"hrsh7th/cmp-nvim-lsp",
		},
		config = function()
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			-- Global rounded border for all LSP floats (hover, signature help, diagnostics)
			local orig_open_floating_preview = vim.lsp.util.open_floating_preview
			vim.lsp.util.open_floating_preview = function(contents, syntax, opts, ...)
				opts = opts or {}
				opts.border = opts.border or "rounded"
				opts.max_width = opts.max_width or 80
				opts.max_height = opts.max_height or 24
				opts.wrap = opts.wrap ~= false
				return orig_open_floating_preview(contents, syntax, opts, ...)
			end

			local function find_nixos_flake()
				local env = vim.env.NIXOS_FLAKE
				if env and env ~= "" then
					return env
				end

				local candidates = {
					-- Layout: <flake>/config/nvim -> <flake>
					vim.fn.fnamemodify(vim.fn.resolve(vim.fn.stdpath("config")), ":h:h"),
					vim.fn.expand("~/NixDotfiles"),
					"/etc/nixos",
				}

				for _, candidate in ipairs(candidates) do
					if vim.fn.filereadable(candidate .. "/flake.nix") == 1 then
						return candidate
					end
				end

				return nil
			end

			local nixos_host = vim.env.NIXOS_HOST or "nixos"
			local nixos_flake = find_nixos_flake()

			local nixd_settings = {
				formatting = { command = { "alejandra" } },
			}

			if nixos_flake then
				nixd_settings.nixpkgs = {
					expr = string.format("import (builtins.getFlake %q).inputs.nixpkgs { }", nixos_flake),
				}

				nixd_settings.options = {
					nixos = {
						expr = string.format(
							"(builtins.getFlake %q).nixosConfigurations.%q.options",
							nixos_flake,
							nixos_host
						),
					},
				}
			end

			vim.lsp.config("*", {
				root_markers = { ".git" },
				capabilities = capabilities,
			})

			-- Lua
			vim.lsp.config("lua_ls", {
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
			})

			-- Java
			vim.lsp.config("jdtls", {
				cmd = { "jdtls" },
				filetypes = { "java" },
				root_markers = { ".git", "pom.xml", "build.gradle", "build.gradle.kts", "settings.gradle" },
			})

			-- Python: basedpyright (types/navigation)
			vim.lsp.config("basedpyright", {
				cmd = { "basedpyright-langserver", "--stdio" },
				filetypes = { "python" },
				root_markers = { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".git" },
				settings = {
					basedpyright = {
						disableOrganizeImports = true, -- ruff handles imports
					},
				},
			})

			-- Python: ruff server (lint + imports)
			vim.lsp.config("ruff", {
				cmd = { "ruff", "server" },
				filetypes = { "python" },
				root_markers = { "pyproject.toml", "ruff.toml", ".ruff.toml", ".git" },
			})

			-- JSON
			vim.lsp.config("jsonls", {
				cmd = { "vscode-json-language-server", "--stdio" },
				filetypes = { "json", "jsonc" },
				root_markers = { "package.json", ".git" },
			})

			-- CSS
			vim.lsp.config("cssls", {
				cmd = { "vscode-css-language-server", "--stdio" },
				filetypes = { "css", "scss", "sass" },
				root_markers = { "package.json", ".git" },
			})

			-- Nix
			vim.lsp.config("nixd", {
				cmd = { "nixd" },
				cmd_env = vim.uv.getuid() == 0 and { NIX_REMOTE = "daemon" } or nil,
				filetypes = { "nix" },
				root_markers = { "flake.nix", "default.nix", ".git" },
				settings = {
					nixd = nixd_settings,
				},
			})

			-- Optional extra servers — uncomment the ones whose binaries you install via Nix
			-- (e.g. clang-tools, gopls, rust-analyzer, typescript-language-server in home.packages)

			-- vim.lsp.config("clangd", {
			-- 	cmd = { "clangd" },
			-- 	filetypes = { "c", "cpp", "objc", "objcpp" },
			-- 	root_markers = { "compile_commands.json", ".clangd", "Makefile", ".git" },
			-- })

			-- vim.lsp.config("gopls", {
			-- 	cmd = { "gopls" },
			-- 	filetypes = { "go", "gomod", "gowork", "gotmpl" },
			-- 	root_markers = { "go.mod", "go.work", ".git" },
			-- 	settings = { gopls = { staticcheck = true } },
			-- })

			-- vim.lsp.config("rust_analyzer", {
			-- 	cmd = { "rust-analyzer" },
			-- 	filetypes = { "rust" },
			-- 	root_markers = { "Cargo.toml", "rust-project.json", ".git" },
			-- 	settings = { ["rust-analyzer"] = { cargo = { allFeatures = true } } },
			-- })

			vim.diagnostic.config({
				virtual_lines = false,
				virtual_text = { prefix = "●", spacing = 4 },
				signs = {
					text = {
						[vim.diagnostic.severity.ERROR] = "✘",
						[vim.diagnostic.severity.WARN] = "▲",
						[vim.diagnostic.severity.HINT] = "⚑",
						[vim.diagnostic.severity.INFO] = "»",
					},
				},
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

			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("UserLspConfig", {}),
				callback = function(ev)
					local client = vim.lsp.get_client_by_id(ev.data.client_id)
					local buf = ev.buf
					local map = function(mode, lhs, rhs, desc)
						vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc })
					end

					map("n", "K", vim.lsp.buf.hover, "Hover")
					map("n", "gd", vim.lsp.buf.definition, "Definition")
					map("n", "gD", vim.lsp.buf.declaration, "Declaration")
					map("n", "gi", vim.lsp.buf.implementation, "Implementation")
					map("n", "go", vim.lsp.buf.type_definition, "Type definition")
					map("n", "gr", vim.lsp.buf.references, "References")
					map("n", "gs", vim.lsp.buf.signature_help, "Signature help")
					map("n", "gl", vim.diagnostic.open_float, "Line diagnostics")
					map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
					map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")
					map("n", "<leader>cf", function()
						vim.lsp.buf.format({ async = true })
					end, "Format buffer")
					map("n", "<F2>", vim.lsp.buf.rename, "Rename")
					map({ "n", "x" }, "<F3>", function()
						vim.lsp.buf.format({ async = true })
					end, "Format")
					map("n", "<F4>", vim.lsp.buf.code_action, "Code action")

					-- Highlight symbol under cursor (once per buffer)
					if
						client
						and client:supports_method("textDocument/documentHighlight")
						and not vim.b[buf].lsp_document_highlight
					then
						vim.b[buf].lsp_document_highlight = true
						local hl_group = vim.api.nvim_create_augroup("UserLspHighlight", { clear = false })
						vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
							buffer = buf,
							group = hl_group,
							callback = vim.lsp.buf.document_highlight,
						})
						vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
							buffer = buf,
							group = hl_group,
							callback = vim.lsp.buf.clear_references,
						})
					end
				end,
			})

			local servers = {
				"lua_ls",
				"jsonls",
				"cssls",
				"nixd",
				"jdtls",
				"basedpyright",
				"ruff",
			}
			for _, server in ipairs(servers) do
				pcall(vim.lsp.enable, server)
			end
		end,
	},
}
