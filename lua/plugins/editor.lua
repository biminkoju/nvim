return {
	{
		"folke/tokyonight.nvim",
		priority = 1000,
		opts = { style = "night" },
		config = function(_, opts)
			require("tokyonight").setup(opts)
			vim.cmd.colorscheme("tokyonight-night")
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter").install({
				"c",
				"cpp",
				"systemverilog",
				"asm",
				"rust",
				"python",
				"lua",
				"javascript",
				"typescript",
				"html",
				"css",
				"java",
			})
			vim.api.nvim_create_autocmd("FileType", {
				callback = function()
					pcall(vim.treesitter.start)
				end,
			})
		end,
	},

	{ "folke/which-key.nvim", event = "VeryLazy", opts = {} },
	{ "lewis6991/gitsigns.nvim", opts = {} },
	{ "stevearc/oil.nvim", opts = {}, keys = { { "-", "<cmd>Oil<cr>" } } },

	{
		"stevearc/conform.nvim",
		opts = {
			formatters_by_ft = {
				cpp = { "clang-format" },
				c = { "clang-format" },
				rust = { "rustfmt" },
				python = { "ruff_format" },
				lua = { "stylua" },
				javascript = { "prettier" },
				typescript = { "prettier" },
				html = { "prettier" },
				css = { "prettier" },
				java = { "google-java-format" },
				verilog = { "verible" },
			},
			format_on_save = { timeout_ms = 1000, lsp_format = "fallback" },
		},
	},
}
