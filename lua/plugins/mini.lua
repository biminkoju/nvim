return {
	"nvim-mini/mini.nvim",
	version = false,
	config = function()
		require("mini.icons").setup()
		MiniIcons.mock_nvim_web_devicons()
		require("mini.pairs").setup()
		require("mini.surround").setup()
		require("mini.ai").setup()
		require("mini.comment").setup()
		require("mini.statusline").setup()
	end,
}
