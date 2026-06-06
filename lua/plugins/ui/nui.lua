return {
	{
		"MunifTanjim/nui.nvim",
		lazy = false,
		config = function()
			vim.g.nui = {}

			-- Helper function to create a simple popup
			function vim.g.nui.popup_text(text, opts)
				opts = opts or {}
				local Popup = require("nui.popup")
				local popup = Popup({
					enter = opts.enter or true,
					focusable = true,
					border = {
						style = opts.border_style or "rounded",
						text = {
							top = opts.title or "[Notice]",
							top_align = "center",
						},
					},
					position = opts.position or "50%",
					size = {
						width = opts.width or "40%",
						height = opts.height or "auto",
					},
				})

				popup:mount()
				vim.api.nvim_buf_set_lines(popup.bufnr, 0, -1, false, vim.split(text, "\n"))

				vim.api.nvim_buf_set_keymap(popup.bufnr, "n", "<Esc>", "", {
					callback = function()
						popup:unmount()
					end,
					noremap = true,
				})

				return popup
			end

			function vim.g.nui.input(prompt, default_value, on_submit)
				local Input = require("nui.input")
				local input = Input({
					position = "50%",
					size = { width = 40 },
					border = {
						style = "single",
						text = {
							top = "[Input]",
							top_align = "center",
						},
					},
				}, {
					prompt = prompt or "> ",
					default_value = default_value or "",
					on_submit = function(value)
						if on_submit then
							on_submit(value)
						end
					end,
					on_close = function()
						print("Input cancelled")
					end,
				})
				input:mount()
				return input
			end

			function vim.g.nui.menu(items, on_submit, title)
				local Menu = require("nui.menu")
				local menu_items = {}
				for _, item in ipairs(items) do
					table.insert(menu_items, Menu.item(item))
				end

				local menu = Menu({
					position = "50%",
					size = {
						width = 30,
						height = math.min(#items + 2, 15),
					},
					border = {
						style = "rounded",
						text = {
							top = title or "[Menu]",
							top_align = "center",
						},
					},
				}, {
					lines = menu_items,
					on_submit = function(item)
						if on_submit then
							on_submit(item.text)
						end
					end,
				})
				menu:mount()
				return menu
			end
		end,
	},
}
