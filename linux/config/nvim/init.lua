-- TODO:
-- - there is no autoindenting. If i write `fn asd() {\n` the cursor is on the start of the line. This should be set up using tree-sitter semantic information. This seems to be a bug, it is enabled in the tree sitter config
-- - setup LSP
--   - keybinds
-- - setup file tree
-- - setup LLM completion
-- - pairing of { " ' ( etc stopped working?
-- - extend selection according to structural information from treesitter
-- - use LSP formatting instead of custom formatters?
-- - use LSP commenting instead of custom plugin? Or in the least this information should be provided by tree-sitter, maybe it is already so?

-- this needs to be setup before initializing lazy.nvim
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- set some background to prevent automatic setting by neovim
-- this will be updated depending on system's theme by a plugin
vim.o.background = "light"

-- don't use plugins in vscode neovim emulation
if not vim.g.vscode then
	require("init_lazy") -- download lazy.nvim
	require("lazy").setup("plugins") -- make the lua/plugins/ a module declaring plugins
end

vim.opt.number = true -- show line numbers
vim.opt.relativenumber = true -- make line numbers relative
vim.opt.termguicolors = true -- enable 24-bit RGB color support
vim.o.cmdheight = 0 -- hides command row when not used
vim.o.showcmdloc = "statusline" -- show partial commands in the statusline

vim.opt.scrolloff = 10 -- keep a distance of 10 lines between the cursor and borders
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true -- turn tab into spaces
vim.opt.linebreak = true
-- TODO: enable only when in LSP
vim.opt.signcolumn = "yes:1" -- always add 1 column padding for diagnostics
vim.opt.confirm = true -- asks instead of erroring in some situations

vim.opt.mouse = "a"

vim.opt.undofile = true -- create a global undo file (you can undo even after reopening the file)

vim.opt.ignorecase = true -- case insensitive searches
vim.opt.smartcase = true -- if a capital is present, do case sensitive search
vim.opt.incsearch = true -- show search matches as you type

-- highlights yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.highlight.on_yank()
	end,
})

-- very common typo remaping
vim.api.nvim_create_user_command("W", "w", { nargs = 0 })
vim.api.nvim_create_user_command("Q", "q", { nargs = 0 })
-- no WQ remapping: use ZZ in normal mode instead

-- ; is the new :
vim.keymap.set("n", ";", ":", {})

-- on C-d/C-u, recenter
vim.keymap.set("n", "<C-d>", "<C-d>zz", {})
vim.keymap.set("n", "<C-u>", "<C-u>zz", {})

-- paste on text without copying the deleted text
vim.keymap.set("v", "<leader>p", '"_dP', {})

-- move block of code up and down
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", {})
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", {})

-- search and replace selection
vim.keymap.set("n", "<leader>sc", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
vim.keymap.set("v", "<leader>sc", [[y:%s/\<<C-r><C-r>"\>/<C-r><C-r>"/gI<Left><Left><Left>]])

-- copy to clipboard with leader y
vim.keymap.set("n", "<leader>y", '"+y', {})
vim.keymap.set("v", "<leader>y", '"+y', {})
vim.keymap.set("n", "<leader>Y", '"+Y', {})
vim.keymap.set("v", "<leader>Y", '"+Y', {})

require("links").setup()
