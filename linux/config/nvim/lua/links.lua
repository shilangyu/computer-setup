local M = {}

M.setup = function()
	-- make package names in plugins/*.lua clickable URLs
	local group = vim.api.nvim_create_augroup("LinkablePackage", { clear = true })
	local ns = vim.api.nvim_create_namespace("linkable_package")

	vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
		pattern = "*/plugins/*.lua",
		group = group,
		callback = function(opts)
			-- schedule this to run after the buffer is fully loaded to ensure Treesitter is ready
			vim.schedule(function()
				-- check if Treesitter is available
				local ok, config = pcall(require, "nvim-treesitter.config")
				if not ok or not vim.tbl_contains(config.get_installed(), "lua") then
					vim.notify("Treesitter Lua parser not found. Cannot make clickable links.", vim.log.levels.WARN)
					return
				end

				-- get the parser for the current buffer
				local parser = vim.treesitter.get_parser(opts.buf, "lua")
				local tree = parser:parse()[1]
				local root = tree:root()

				-- extract literal string contents (so without surrounding ", ' , [[)
				local query = vim.treesitter.query.parse("lua", "(string_content) @str")

				for _, node, _ in query:iter_captures(root, opts.buf) do
					local text = vim.treesitter.get_node_text(node, opts.buf)
					if string.match(text, "^[^/]+/[^/]+$") then
						local row1, col1, row2, col2 = node:range()
						vim.api.nvim_buf_set_extmark(
							opts.buf,
							ns,
							row1,
							col1,
							{ end_row = row2, end_col = col2, url = "https://github.com/" .. text }
						)
					end
				end
			end)
		end,
	})
end

return M
