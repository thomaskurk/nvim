return {
	{
		"folke/snacks.nvim",
		--		priority = 1000,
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
	},
}
