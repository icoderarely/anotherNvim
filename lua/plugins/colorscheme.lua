return {
	-- {
	-- 	"sainnhe/gruvbox-material",
	-- 	enabled = true,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		-- Base options
	-- 		vim.g.gruvbox_material_background = "hard" -- Options: soft, medium, hard
	-- 		vim.g.gruvbox_material_foreground = "mix" -- Options: original, mix, material
	-- 		vim.g.gruvbox_material_ui_contrast = "high" -- Options: low, medium, high
	-- 		vim.g.gruvbox_material_cursor = "auto"
	-- 		vim.g.gruvbox_material_transparent_background = 0 -- Default to opaque
	--
	-- 		-- Statusline style options
	-- 		vim.g.gruvbox_material_statusline_style = "mix" -- Options: original, material, mix, afterglow
	-- 		vim.g.gruvbox_material_float_style = "bright"
	--
	-- 		-- Load colorscheme
	-- 		vim.cmd.colorscheme("gruvbox-material")
	--
	-- 		-- Toggle transparency
	-- 		local transparent = false
	-- 		local toggle_transparency = function()
	-- 			transparent = not transparent
	-- 			vim.g.gruvbox_material_transparent_background = transparent and 1 or 0
	-- 			vim.cmd.colorscheme("gruvbox-material")
	-- 		end
	--
	-- 		vim.keymap.set("n", "<leader>tg", toggle_transparency, { noremap = true, silent = true })
	--
	-- 		-- Optional: custom highlights for StatusLine
	-- 		-- vim.api.nvim_set_hl(0, "StatusLine", { bg = "#1C2021", fg = "#ebdbb2", bold = false })
	-- 		-- vim.api.nvim_set_hl(0, "StatusLineNC", { bg = "#1C2021", fg = "#928374", bold = false })
	-- 	end,
	-- },

	-- {
	-- 	"nyoom-engineering/oxocarbon.nvim",
	-- 	enabled = true,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		-- Background setting
	-- 		vim.opt.background = "dark" -- or "light" if you want
	--
	-- 		-- Load colorscheme
	-- 		vim.cmd.colorscheme("oxocarbon")
	--
	-- 		-- Optional: add a transparency toggle (like you had for gruvbox)
	-- 		local transparent = false
	-- 		local toggle_transparency = function()
	-- 			transparent = not transparent
	-- 			if transparent then
	-- 				vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
	-- 				vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
	-- 			else
	-- 				vim.cmd.colorscheme("oxocarbon")
	-- 			end
	-- 		end
	--
	-- 		vim.keymap.set("n", "<leader>to", toggle_transparency, { noremap = true, silent = true })
	-- 	end,
	-- },
	-- {
	-- 	"navarasu/onedark.nvim",
	-- 	enabled = true,
	-- 	priority = 1000, -- load before all other start plugins
	-- 	config = function()
	-- 		require("onedark").setup({
	-- 			style = "deep", -- options: dark, darker, cool, deep, warm, warmer, light
	-- 		})
	-- 		require("onedark").load()
	-- 	end,
	-- },
	{
		"sainnhe/gruvbox-material",
		lazy = false,
		priority = 1000,
		config = function()
			-- Background
			vim.opt.background = "dark"

			-- Gruvbox-material options
			vim.g.gruvbox_material_background = "hard" -- 'hard', 'medium', 'soft'
			vim.g.gruvbox_material_better_performance = 1
			vim.g.gruvbox_material_enable_italic = true

			-- Load colorscheme
			vim.cmd("colorscheme gruvbox-material")
		end,
	},
}
