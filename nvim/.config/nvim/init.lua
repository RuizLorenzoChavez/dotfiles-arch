vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Set leader key BEFORE loading lazy.nvim or plugins
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.options")
require("config.keymaps")
require("config.lazy")
