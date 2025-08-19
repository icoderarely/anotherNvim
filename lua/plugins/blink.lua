return {
	{ "L3MON4D3/LuaSnip", keys = {} },
	{
		"saghen/blink.cmp",
		dependencies = {
			"rafamadriz/friendly-snippets",
		},
		version = "*",
		config = function()
			require("blink.cmp").setup({
				snippets = { preset = "luasnip" },
				signature = { enabled = true },
				appearance = {
					use_nvim_cmp_as_default = true,
					nerd_font_variant = "normal",
				},
				sources = {
					default = {
						"lsp", -- language servers (html, cssls, tsserver, pyright, gopls, clangd, etc.)
						"path", -- filesystem paths
						"buffer", -- words from open buffers
						"snippets", -- luasnip + friendly-snippets
						-- "lazydev",
					},
					providers = {
						-- lazydev = {
						-- 	name = "LazyDev",
						-- 	module = "lazydev.integrations.blink",
						-- 	score_offset = 100,
						-- },
						snippets = {
							name = "LuaSnip",
							module = "blink.cmp.sources.snippets",
							score_offset = 100, -- boost priority like you had in cmp
						},
					},
				},
				keymap = {
					["<C-f>"] = {}, -- unbind if you use it for something else
					["<CR>"] = { "accept", "fallback" },
					["<Tab>"] = { "select_next", "fallback" },
					["<S-Tab>"] = { "select_prev", "fallback" },
				},
				cmdline = {
					enabled = false,
				},
				completion = {
					menu = {
						scrolloff = 1,
						scrollbar = false,
						border = "rounded",
						draw = {
							columns = {
								{ "kind_icon" },
								{ "label", "label_description", gap = 1 },
								{ "kind" },
								{ "source_name" },
							},
						},
					},
					documentation = {
						window = {
							scrollbar = false,
							winhighlight = "Normal:BlinkCmpDoc,FloatBorder:BlinkCmpDocBorder,EndOfBuffer:BlinkCmpDoc",
							border = "rounded",
						},
						auto_show = true,
						auto_show_delay_ms = 500,
					},
				},
			})

			-- Load friendly-snippets + custom luasnip snippets
			require("luasnip.loaders.from_vscode").lazy_load()

			require("luasnip.loaders.from_vscode").lazy_load({
				paths = { "~/.config/nvim/snippets/" },
			})
		end,
	},
}
