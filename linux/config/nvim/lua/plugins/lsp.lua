return {
	{
		"https://github.com/neovim/nvim-lspconfig",
		init = function()
			vim.lsp.enable({ "lua_ls", "terraformls", "fish_lsp", "gopls", "tinymist", "bashls" })
			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						runtime = {
							version = "LuaJIT",
							path = {
								"lua/?.lua",
								"lua/?/init.lua",
							},
						},
						completion = {
							enable = true,
						},
						diagnostics = {
							enable = true,
							globals = { "vim" },
						},
						workspace = {
							library = { vim.env.VIMRUNTIME },
							checkThirdParty = false,
						},
					},
				},
			})
		end,
	},
}
