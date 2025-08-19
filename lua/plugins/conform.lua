return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	keys = {
		{
			"<leader>f",
			function()
				require("conform").format({ async = true }, function(err, did_edit)
					if not err and did_edit then
						vim.notify("Formatted ✔", vim.log.levels.INFO, { title = "Conform" })
					end
				end)
			end,
			mode = { "n", "v" },
			desc = "[F]ormat buffer",
		},
	},
	opts = {
		notify_on_error = false,

		-- format on save, but disable fallback for cpp (no standard style)
		format_on_save = function(bufnr)
			local disable_filetypes = { c = true, cpp = true }
			local lsp_format_opt = disable_filetypes[vim.bo[bufnr].filetype] and "never" or "fallback"
			return {
				timeout_ms = 800,
				lsp_format = lsp_format_opt,
			}
		end,

		-- Custom formatter args
		formatters = {
			prettier = {
				prepend_args = {
					"--single-quote",
					"--no-bracket-spacing",
					"--print-width",
					"80",
					"--tab-width",
					"2",
					"--config-precedence",
					"prefer-file",
				},
			},
		},

		-- Formatters by language
		formatters_by_ft = {
			-- Web
			javascript = { "prettier" },
			javascriptreact = { "prettier" },
			typescript = { "prettier" },
			typescriptreact = { "prettier" },
			html = { "prettier" },
			css = { "prettier" },
			json = { "prettier" },
			yaml = { "prettier" },
			markdown = { "prettier" },

			-- Lua
			lua = { "stylua" },

			-- Go
			go = { "goimports", "gofmt" },

			-- Python
			python = { "isort", "black" },

			-- C++ (manual format via clang-format if you want later)
		},
	},

	-- let gq and formatexpr use Conform
	init = function()
		vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
	end,
}
