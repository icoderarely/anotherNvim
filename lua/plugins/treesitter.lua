return {
	-- Treesitter
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		main = "nvim-treesitter.configs",
		opts = {
			ensure_installed = {
				"bash",
				"c",
				"cpp",
				"python",
				"go",
				"html",
				"css",
				"javascript",
				"typescript",
				"tsx",
				"lua",
				"luadoc",
				"vim",
				"vimdoc",
				"json",
				"yaml",
				"toml",
				"dockerfile",
				"sql",
				"graphql",
				"markdown",
				"markdown_inline",
				"gitignore",
				"diff",
			},
			auto_install = true,
			highlight = {
				enable = true,
				additional_vim_regex_highlighting = false,
			},
			indent = {
				enable = true,
				disable = { "ruby" },
			},
		},
	},

	-- Sticky function/class context at the top
	{
		"nvim-treesitter/nvim-treesitter-context",
		opts = {
			enable = true,
			max_lines = 3, -- how many lines of context to show
			min_window_height = 0,
			line_numbers = true,
			multiline_threshold = 20,
			trim_scope = "outer",
			mode = "cursor", -- top based on cursor, not window
		},
	},

	-- Textobjects: semantic motions and selections
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		dependencies = "nvim-treesitter/nvim-treesitter",
	},
}
