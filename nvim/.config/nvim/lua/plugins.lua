-- Plugins
-- Pack guide: https://echasnovski.com/blog/2026-03-13-a-guide-to-vim-pack#update
vim.pack.add({
  'https://github.com/ibhagwan/fzf-lua',
  'https://github.com/nvim-treesitter/nvim-treesitter', -- also $ brew install tree-sitter-cli
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/karb94/neoscroll.nvim',
  'https://github.com/mfussenegger/nvim-dap',
  'https://github.com/stevearc/oil.nvim',
  'https://github.com/kdheepak/lazygit.nvim',
  'https://github.com/esmuellert/codediff.nvim',
  'https://github.com/goolord/alpha-nvim',
  'https://github.com/MeanderingProgrammer/render-markdown.nvim',
  { src = 'https://github.com/saghen/blink.cmp', version = vim.version.range('1.x') }, -- pinning so rust binary dependency automatically downloads
  -- Colorschemes
  'https://github.com/rebelot/kanagawa.nvim',
  { src = 'https://github.com/rose-pine/neovim', name = 'rose-pine' },
  'https://github.com/vossenwout/guts.nvim',
  'https://github.com/nyoom-engineering/oxocarbon.nvim',
  'https://github.com/folke/which-key.nvim',
  'https://github.com/mason-org/mason.nvim',
  'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim',
  'https://github.com/NeogitOrg/neogit',
  'https://github.com/lewis6991/gitsigns.nvim',
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter-textobjects', version = 'main' },
  'https://github.com/igorlfs/nvim-dap-view',
  'https://github.com/JarnDev/autodap.nvim',
  'https://gitlab.com/david_wright/image-view.nvim',
  'https://gitlab.com/david_wright/nvim-dap-image',
  'https://github.com/theHamsta/nvim-dap-virtual-text',
  'https://github.com/xheisenbugx/org.nvim',
  'https://github.com/iamkarasik/sonarqube.nvim',
})
require('plugins.colorscheme')
require('plugins.fzf')
require('plugins.alpha')
require('plugins.oil')
require('plugins.git')
require('plugins.gitsigns')
require('plugins.blink')
require('plugins.dap')
require('plugins.markdown')
require('plugins.lsp')
require('plugins.treesitter')
--require("plugins.lspsaga")
-- require("plugins.rust")
-- require("plugins.clangd")
-- require("plugins.lsp")
require('plugins.sonarqube')
-- require("plugins.formatting")
-- require("plugins.dap")
-- require("plugins.neotest")
-- require("plugins.trouble")
-- require("plugins.editing")
-- require("plugins.navigation")
-- require("plugins.ui")
-- require("plugins.render-markdown")
-- require("plugins.image")
require('plugins.neoscroll')
-- require("plugins.lualine")
-- require("plugins.blink")
-- require("plugins.copilot")
-- require("plugins.codecompanion")
-- require("plugins.tiny-cmdline")
-- require("plugins.telescope")
-- require("plugins.fastapi")
require('plugins.codediff')
-- require("plugins.neogit")
require('plugins.org')
-- require("plugins.neo-tree")
-- require("plugins.barbecue")
-- require("plugins.go")
