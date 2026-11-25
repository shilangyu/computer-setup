-- TODO:
-- - setup LLM completion
-- - pairing of { " ' ( etc stopped working?
-- - extend selection according to structural information from treesitter

-- this needs to be setup before initializing lazy.nvim
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- set some background to prevent automatic setting by neovim
-- this will be updated depending on system's theme by a plugin
vim.opt.background = "light"

-- don't use plugins in vscode neovim emulation
if not vim.g.vscode then
	require("init_lazy") -- download lazy.nvim
	require("lazy").setup("plugins") -- make the lua/plugins/ a module declaring plugins
end

vim.opt.number = true -- show line numbers
vim.opt.relativenumber = true -- make line numbers relative
vim.opt.termguicolors = true -- enable 24-bit RGB color support
if not vim.g.vscode then
	vim.opt.cmdheight = 0 -- hides command row when not used
end
vim.opt.showcmdloc = "statusline" -- show partial commands in the statusline

vim.opt.scrolloff = 10 -- keep a distance of 10 lines between the cursor and borders
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true -- turn tab into spaces
vim.opt.linebreak = true
vim.opt.confirm = true -- asks instead of erroring in some situations

vim.opt.mouse = "a"

vim.opt.undofile = true -- create a global undo file (you can undo even after reopening the file)
vim.opt.updatetime = 1000 -- after how many milliseconds should the CursorHold event trigger

vim.opt.ignorecase = true -- case insensitive searches
vim.opt.smartcase = true -- if a capital is present, do case sensitive search
vim.opt.incsearch = true -- show search matches as you type

vim.opt.foldlevelstart = 99 -- by default have everything unfolded
vim.opt.foldmethod = "indent" -- do folding based on indentation

-- show diagnostics inline
vim.diagnostic.config({ virtual_text = true })

-- highlights yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.highlight.on_yank()
	end,
})

-- save file without triggering autocommands
vim.api.nvim_create_user_command("W", "noautocmd w", { nargs = 0 })

-- ; is the new :
vim.keymap.set("n", ";", ":", {})

-- <esc><esc> turns off the current search
vim.keymap.set("n", "<esc><esc>", ":nohlsearch<CR>", { silent = true })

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
vim.keymap.set({ "n", "v" }, "<leader>y", '"+y', {})
vim.keymap.set({ "n", "v" }, "<leader>Y", '"+Y', {})

require("links").setup()
