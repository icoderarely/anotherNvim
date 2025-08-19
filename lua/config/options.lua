local opt = vim.opt

-- [] general options
-- show line numbers
opt.number = true
-- relative line numbers, for better navigation
opt.relativenumber = true
-- popup menu height
opt.pumheight = 5
-- set dir for undo file
-- opt.undodir = '~/.somewhere'
-- prompt before saving files
opt.confirm = true
-- enable mouse in all modes
opt.mouse = "a"
-- system clipboard
opt.clipboard = "unnamedplus"
-- disable swap/backup/unfo files
opt.swapfile = false
opt.backup = false
opt.undofile = false
-- hide tildes at the bottom of files (global setting)
opt.fillchars = { eob = " " }
-- dont show mode, since in status line
opt.showmode = false
-- Keep signcolumn on by default
opt.signcolumn = "yes"
-- Enable break indent
vim.opt.breakindent = true

-- [] search settings
-- highlight search results
opt.hlsearch = true
-- clear search with <esc>
vim.keymap.set("n", "<esc>", "<cmd>nohlsearch<cr>", { noremap = true, silent = true })
-- ignore case in search (case-insensitive)
opt.ignorecase = true
-- case-sensitive for uppercase search
opt.smartcase = true

-- [] display settings
-- enable true color
opt.termguicolors = true
-- highlight current line
opt.cursorline = true
-- vertical splits to right
opt.splitright = true
-- horizontal splits to below
opt.splitbelow = true

-- [] tabs and indentation
-- number of spaces a tab counts
opt.tabstop = 2
-- spaces for each indentation level >>(indent) <<(unindent)
opt.shiftwidth = 2
-- convert tabs to spaces
opt.expandtab = true
-- adjust indentation based on syntax of code
vim.opt.smartindent = true
vim.opt.cindent = true
vim.opt.autoindent = true

-- JSX/TSX specific indentation settings
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
	callback = function()
		vim.opt_local.cindent = true
		vim.opt_local.smartindent = true
		-- Enable proper JSX indentation
		vim.bo.indentexpr = "nvim_treesitter#indent()"
	end,
})
--  indentation from prev line
opt.autoindent = true

-- faster updates: helpful with lsp or auto-completions
opt.updatetime = 250
-- wait time before considering sequence is finished
opt.timeoutlen = 300

-- format options
-- treat hyphenated words as single word
opt.iskeyword:append("-")

-- Diagnostic colors (signs configuration is handled in LSP config)
-- vim.api.nvim_set_hl(0, "DiagnosticSignError", { fg = "#ff6b6b" })
-- vim.api.nvim_set_hl(0, "DiagnosticSignWarn",  { fg = "#f1c40f" })
-- vim.api.nvim_set_hl(0, "DiagnosticSignInfo",  { fg = "#4db5bd" })
-- vim.api.nvim_set_hl(0, "DiagnosticSignHint",  { fg = "#6c6cff" })

vim.filetype.add({
	extension = {
		env = "dotenv",
	},
	filename = {
		[".env"] = "dotenv",
		["env"] = "dotenv",
	},
	pattern = {
		["[jt]sconfig.*.json"] = "jsonc",
		["%.env%.[%w_.-]+"] = "dotenv",
	},
})

vim.opt.showcmd = false -- Don't show the command in the last line
