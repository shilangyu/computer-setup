return {
	{
		"Julian/lean.nvim",
		event = { "BufReadPre *.lean", "BufNewFile *.lean" },
		config = function(_, opts)
			vim.g.lean_config = opts
		end,
		opts = {
			mappings = true,
			on_imports_out_of_date = function(_)
				-- don't do anything, I will restart the file myself
			end,
		},
	},
}
