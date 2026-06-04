local function set_theme()
	vim.schedule(function()
		local new_colorscheme = vim.o.background == "dark" and "dracula" or "catppuccin-latte"
		if vim.g.colors_name ~= new_colorscheme then
			vim.cmd.colorscheme(new_colorscheme)
			vim.cmd.syntax("reset")
		end
	end)
end

return {
	{ "catppuccin/nvim", name = "catppuccin", priority = 1000, opts = { auto_integrations = true } },
	{
		"dracula/vim",
		name = "dracula",
		priority = 1000,
	},
	{
		"f-person/auto-dark-mode.nvim",
		opts = { update_interval = 10000 },
		init = function()
			local theme_sync = vim.api.nvim_create_augroup("ThemeSync", { clear = true })
			vim.api.nvim_create_autocmd("OptionSet", {
				pattern = "background",
				group = theme_sync,
				callback = set_theme,
			})
		end,
	},
}
