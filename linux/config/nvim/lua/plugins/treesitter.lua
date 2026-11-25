return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	init = function()
		vim.api.nvim_create_autocmd("FileType", {
			callback = function()
				local ok, _ = pcall(vim.treesitter.start)
				if not ok then
					return
				end
				vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				vim.wo.foldmethod = "expr"
				vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
			end,
		})
		vim.api.nvim_create_autocmd("User", {
			pattern = "TSUpdate",
			callback = function()
				require("nvim-treesitter.parsers").rocq = {
					install_info = {
						url = "https://github.com/aruzdh/tree-sitter-rocq",
						queries = "queries",
					},
				}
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
			"rocq",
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
