return {
	{
		"folke/snacks.nvim",
		priority = 1000,
		opts = {
			indent = {
				enabled = true,
				char = "│",
				scope = {
                    underline = true,
                    enabled = true,
				},
			},
			dashboard = {
				sections = {
					{ section = "header" },
					{ section = "keys", gap = 1, padding = 1 },
				},
				preset = {
					header = [[
                                                                    
      ████ ██████           █████      ██                     
     ███████████             █████                             
     █████████ ███████████████████ ███   ███████████   
    █████████  ███    █████████████ █████ ██████████████   
   █████████ ██████████ █████████ █████ █████ ████ █████   
 ███████████ ███    ███ █████████ █████ █████ ████ █████  
██████  █████████████████████ ████ █████ █████ ████ ██████ 
]],
					keys = {
						{ icon = " ", key = "n", desc = "New file", action = ":ene | startinsert" },
						{
							icon = " ",
							key = "r",
							desc = "Recent files",
							action = ":lua Snacks.dashboard.pick('oldfiles')",
						},
						{
							icon = " ",
							key = "f",
							desc = "Find file",
							action = ":lua Snacks.dashboard.pick('files')",
						},
						{ icon = " ", key = "z", desc = "Zoxide", action = ":lua Snacks.picker.zoxide()" },
						{ icon = " ", key = "p", desc = "Projects/Repos", action = ":lua Snacks.picker.projects()" },
                        { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
						{
							icon = " ",
							key = "c",
							desc = "Config",
							action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
						},
					},
				},
			},
		},
		config = function(_, opts)
			require("snacks").setup(opts)

			vim.defer_fn(function()
				local dashboard_groups = {
					"SnacksDashboard",
					"SnacksDashboardTitle",
					"SnacksDashboardIcon",
					"SnacksDashboardDesc",
					"SnacksDashboardKey",
					"SnacksDashboardHeader",
					"SnacksDashboardFooter",
				}

				for _, group in ipairs(dashboard_groups) do
					local success = pcall(vim.api.nvim_get_hl, 0, { name = group })
					if not success then
						vim.api.nvim_set_hl(0, group, {})
					end
				end
			end, 50)

			-- Force set laststatus to 0 for dashboard only
			vim.api.nvim_create_autocmd("FileType", {
				pattern = "snacks_dashboard",
				callback = function()
					vim.opt_local.laststatus = 0
					pcall(vim.cmd.LualineHide)
					vim.opt_local.statusline = ""
				end,
			})

			vim.api.nvim_create_autocmd("BufLeave", {
				pattern = "snacks_dashboard",
				callback = function()
					vim.opt.laststatus = 3
					pcall(vim.cmd.LualineResume)
				end,
			})

			vim.api.nvim_create_autocmd("User", {
				pattern = "SnacksDashboardOpened",
				callback = function()
					vim.opt_local.laststatus = 0
					pcall(vim.cmd.LualineHide)
					vim.opt.fillchars:append({ eob = " " })
				end,
			})

			vim.api.nvim_create_autocmd("User", {
				pattern = "SnacksDashboardClosed",
				callback = function()
					vim.opt.laststatus = 3
					pcall(vim.cmd.LualineResume)
					vim.opt.fillchars:remove({ eob = " " })
				end,
			})
		end,
	},
}
