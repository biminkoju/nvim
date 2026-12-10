return {
	{
		"folke/trouble.nvim",
		opts = {},
		cmd = "Trouble",
		keys = {
			{ "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>" },
			{ "<leader>xr", "<cmd>Trouble lsp_references toggle<cr>" },
		},
	},

	{
		"folke/flash.nvim",
		event = "VeryLazy",
		opts = {},
		keys = { {
			"s",
			mode = { "n", "x", "o" },
			function()
				require("flash").jump()
			end,
		} },
	},

	{
		"folke/todo-comments.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {},
		keys = { { "<leader>ft", "<cmd>TodoTelescope<cr>" } },
	},

	{ "mrcjkb/rustaceanvim", version = "^6", lazy = false },
}
