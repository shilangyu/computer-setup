return {
	"https://github.com/neovim/nvim-lspconfig",
	init = function()
		vim.lsp.enable({
			"lua_ls",
			"terraformls",
			"fish_lsp",
			"gopls",
			"tinymist",
			"bashls",
			"ocamllsp",
			"pyrefly",
		})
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

		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("MyLspConfig", { clear = true }),
			callback = function(args)
				local client = vim.lsp.get_client_by_id(args.data.client_id)
				local bufnr = args.buf

				vim.wo.signcolumn = "yes:1" -- add 1 column padding for diagnostics

				-- enable folding with LSP
				if client and client:supports_method("textDocument/foldingRange") then
					vim.wo.foldmethod = "expr"
					vim.wo.foldexpr = "v:lua.vim.lsp.foldexpr()"
				end

				-- go to definition
				vim.keymap.set("n", "grd", vim.lsp.buf.definition, { desc = "vim.lsp.buf.definition()" })

				-- highlight (references) whenever cursor stays for longer in some place
				if client and client.server_capabilities.documentHighlightProvider then
					local highlight_augroup = vim.api.nvim_create_augroup("lsp_document_highlight", { clear = false })
					-- clear autocmds for this buffer to prevent duplicate highlights
					vim.api.nvim_clear_autocmds({ buffer = bufnr, group = highlight_augroup })

					vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
						buffer = bufnr,
						group = highlight_augroup,
						callback = vim.lsp.buf.document_highlight,
					})
					vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
						buffer = bufnr,
						group = highlight_augroup,
						callback = vim.lsp.buf.clear_references,
					})
				end
			end,
		})
	end,
}
