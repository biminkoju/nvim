return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		picker = { enabled = true },
		indent = { enabled = true },
		bigfile = { enabled = true },
		notifier = { enabled = true },
		words = { enabled = true },
		lazygit = { enabled = true },
	},
	keys = {
		{
			"<leader>ff",
			function()
				Snacks.picker.files()
			end,
		},
		{
			"<leader>fg",
			function()
				Snacks.picker.grep()
			end,
		},
		{
			"<leader>fb",
			function()
				Snacks.picker.buffers()
			end,
		},
		{
			"<leader>fs",
			function()
				Snacks.picker.lsp_workspace_symbols()
			end,
		},
		{
			"<leader>gg",
			function()
				Snacks.lazygit()
			end,
		},
		{
			"<C-/>",
			function()
				Snacks.terminal()
			end,
			mode = { "n", "t" },
		},
	},
}
