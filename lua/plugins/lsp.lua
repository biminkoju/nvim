return {
	{ "neovim/nvim-lspconfig" },
	{ "mason-org/mason.nvim", opts = {} },
	{
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {
			library = {
				{ path = "snacks.nvim", words = { "Snacks" } },
			},
		},
	},
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
		opts = {
			ensure_installed = {
				"clangd", -- C++
				"verible", -- Verilog / SystemVerilog
				"rust_analyzer", -- Rust
				"pyright", -- Python (types)
				"ruff", -- Python (lint and format)
				"lua_ls", -- Lua
				"ts_ls", -- JavaScript / TypeScript
				"html",
				"cssls",
			},
			-- nvim-jdtls starts the Java server. Mason must not start it too.
			automatic_enable = { exclude = { "rust_analyzer" } },
		},
		config = function(_, opts)
			vim.lsp.config("ruff", {
				on_attach = function(client)
					client.server_capabilities.hoverProvider = false
				end,
			})
			require("mason-lspconfig").setup(opts)
			vim.lsp.enable("asm_lsp")
		end,
	},
	{
		"saghen/blink.cmp",
		version = "1.*",
		opts = { keymap = { preset = "default" } },
		config = function(_, opts)
			require("blink.cmp").setup(opts)
			vim.lsp.config("*", {
				capabilities = require("blink.cmp").get_lsp_capabilities(),
			})
		end,
	},
}
