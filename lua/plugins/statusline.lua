return {
	"nvim-lualine/lualine.nvim",
	config = function()
		local hide_in_width = function()
			return vim.fn.winwidth(0) > 80
		end

		local mode = {
			"mode",
			fmt = function(str)
				return " " .. str
			end,
		}

		local filename = {
			"filename",
			file_status = true,
			path = 0, -- 0 = filename, 1 = relative, 2 = absolute
		}

		local diagnostics = {
			"diagnostics",
			sources = { "nvim_diagnostic" }, -- could switch to "vim_diagnostic"
			sections = { "error", "warn" },
			symbols = { error = " ", warn = " " },
			colored = true,
			cond = hide_in_width,
		}

		local diff = {
			"diff",
			symbols = { added = " ", modified = " ", removed = " " },
			colored = true,
			cond = hide_in_width,
		}

		-- Show attached LSP client names
		local lsp = {
			function()
				local clients = vim.lsp.get_clients({ bufnr = 0 })
				if #clients == 0 then
					return "No LSP"
				end
				local names = {}
				for _, client in ipairs(clients) do
					table.insert(names, client.name)
				end
				return " " .. table.concat(names, ",")
			end,
			cond = hide_in_width,
		}

		require("lualine").setup({
			options = {
				icons_enabled = true,
				theme = os.getenv("NVIM_THEME") or "gruvbox-material",
				section_separators = { left = "", right = "" },
				component_separators = { left = "", right = "" },
				disabled_filetypes = { "alpha", "neo-tree", "Avante" },
			},
			sections = {
				lualine_a = { mode },
				lualine_b = { "branch" },
				lualine_c = { filename },
				lualine_x = {
					diagnostics,
					diff,
					lsp,
					{ "encoding", cond = hide_in_width },
					{ "filetype", cond = hide_in_width },
				},
				lualine_y = { "location" },
				lualine_z = { "progress" },
			},
			inactive_sections = {
				lualine_c = { { "filename", path = 1 } },
				lualine_x = { { "location", padding = 0 } },
			},
			extensions = { "fugitive" },
		})
	end,
}
