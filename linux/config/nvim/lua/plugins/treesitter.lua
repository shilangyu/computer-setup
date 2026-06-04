return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	init = function()
		vim.api.nvim_create_autocmd("FileType", {
			-- TODO: find out if incremental_selection is interesting
			callback = function()
				local ok, _ = pcall(vim.treesitter.start)
				if not ok then
					return
				end
				vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				-- vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
				-- vim.wo[0][0].foldmethod = 'expr'
			end,
		})
		local ensure_installed = {
			"c",
			"cpp",
			"css",
			"fish",
			"go",
			"html",
			"java",
			"javascript",
			"json",
			"markdown",
			"lua",
			"python",
			"query",
			"rust",
			"yaml",
			"scala",
			"svelte",
			"tsx",
			"typescript",
			"typst",
			"vim",
			"vimdoc",
		}
		local already_installed = require("nvim-treesitter.config").get_installed()
		local parsers_to_install = vim.iter(ensure_installed)
			:filter(function(parser)
				return not vim.tbl_contains(already_installed, parser)
			end)
			:totable()
		require("nvim-treesitter").install(parsers_to_install)
	end,
}
