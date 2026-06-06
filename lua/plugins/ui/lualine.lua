return {
	"nvim-lualine/lualine.nvim",
	event = "VeryLazy",
	config = function()
		require("lualine").setup({
			options = {
				component_separators = "󰇝",
				section_separators = { left = "", right = "" },
				globalstatus = true,
			},
			sections = {
				lualine_a = {
					{ "mode", separator = { left = "", right = "" }, right_padding = 2 },
				},
				lualine_b = {
					{
						function()
							local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":t")
							if filename == "" then
								filename = "[No Name]"
							end

							-- Try to get git branch
							local branch = nil
							local handle = io.popen("git branch --show-current 2>/dev/null")
							if handle then
								branch = handle:read("*l")
								handle:close()
							end

							if branch and branch ~= "" then
								return " " .. " " .. "" .. branch .. "  " .. "  " .. filename
							else
								return " " .. filename
							end
						end,
						separator = { left = "", right = "" },
					},
				},
				lualine_c = { "diagnostics", "diff", "lsp_status" },
				lualine_x = { "searchcount", "selectioncount", "encoding", "fileformat", "filetype" },
				lualine_y = {
					{
						"progress",
						icon = "󰍉",
						separator = { left = "", right = "" },
						padding = { left = 1, right = 2 },
					},
				},
				lualine_z = {
					{
						"location",
						icon = "",
						separator = { left = "", right = "" },
						padding = { left = 1, right = 1 },
					},
				},
			},
		})
	end,
}
