-- Core paths and plugin manager
require("core.mason-path")
require("core.lsp")

-- Base configuration
require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.healthcheck")

-- Setup lazy.nvim (plugin manager)
require("core.lazy")
