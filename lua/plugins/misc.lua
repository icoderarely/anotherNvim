return {
	{ "christoomey/vim-tmux-navigator", lazy = false },
	{
		"folke/snacks.nvim",
		dependencies = { "MunifTanjim/nui.nvim" },
	},
	{
		"lewis6991/gitsigns.nvim",
		opts = {
			signs = {
				add = { text = "+" },
				change = { text = "~" },
				delete = { text = "_" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
			},
		},
	},
	{ "windwp/nvim-ts-autotag" },
	{ "folke/which-key.nvim" },
	{
		"nvchad/nvim-colorizer.lua",
		config = function()
			require("colorizer").setup({
				filetypes = { "*" },
				user_default_options = {
					RGB = true,
					RRGGBB = true,
					names = true,
					AARRGGBB = true,
					mode = "background",
					virtualtext = "■",
				},
			})
		end,
	},
	{
		"kylechui/nvim-surround",
		version = "*",
		event = "VeryLazy",
		config = true,
	},
	{ "windwp/nvim-autopairs", event = "InsertEnter", config = true },
	{
		"echasnovski/mini.animate",
		opts = {
			open = {
				enable = false,
			},
			close = {
				enable = false,
			},
		},
	},
}
