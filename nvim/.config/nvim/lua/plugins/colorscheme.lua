-- Kanagawa Colorscheme
require('kanagawa').setup({
	colors = {
		theme = {
			all = {
				ui = {
					bg_gutter = "none"
				}
			}
		}
	}
})
-- vim.cmd('colorscheme kanagawa-wave')
-- Guts Colorscheme
vim.opt.background = "dark"
vim.cmd.colorscheme("oxocarbon")

-- Rose pine Colorscheme
require("rose-pine").setup()
-- vim.cmd.colorscheme("rose-pine-dawn")

