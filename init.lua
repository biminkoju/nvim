vim.g.mapleader = " "

local o = vim.opt
o.number = true
o.relativenumber = true
o.expandtab = true
o.shiftwidth = 2
o.signcolumn = "yes"
o.termguicolors = true
o.ignorecase = true -- search ignores case...
o.smartcase = true -- ...unless you type a capital letter
o.undofile = true -- undo history survives a restart
o.scrolloff = 8 -- keeps 8 lines visible around the cursor
o.splitright = true
o.splitbelow = true
o.cursorline = true
o.updatetime = 250 -- faster hover and diagnostics
o.timeoutlen = 400 -- which-key appears sooner
o.signcolumn = "yes"
o.inccommand = "split" -- shows live preview for :s
o.confirm = true -- asks before you quit with unsaved files

vim.diagnostic.config({
	virtual_text = true,
	severity_sort = true,
})
-- keymaps

local map = vim.keymap.set
map("n", "<Esc>", "<cmd>nohlsearch<cr>")
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")
map("n", "[d", function()
	vim.diagnostic.jump({ count = -1 })
end)
map("n", "]d", function()
	vim.diagnostic.jump({ count = 1 })
end)
map("n", "<leader>e", vim.diagnostic.open_float)
map("n", "<leader>f", function()
	require("conform").format({ lsp_format = "fallback" })
end)

-- auto cmd

vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.hl.on_yank()
	end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
	callback = function(ev)
		local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
		if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(ev.buf) then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client and client:supports_method("textDocument/inlayHint") then
			vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
		end
	end,
})

-- pluginmanager

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		"https://github.com/folke/lazy.nvim.git",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)
require("lazy").setup("plugins")
vim.treesitter.language.register("systemverilog", "verilog")
vim.opt.clipboard = "unnamedplus"
