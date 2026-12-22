-- Set <space> as leader (must happen before other plugins loaded)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

require('options')
require('keymaps')
require("commands")
require("plugins")




