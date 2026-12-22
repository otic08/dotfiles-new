
-- Relative line numbers
vim.o.relativenumber = true
vim.o.number = true -- display absolute line number instead of 0

-- Case-insensitive searching unless we use capital letters
vim.o.ignorecase = true
vim.o.smartcase = true

-- Raise dialog if you close unsaved buffer (prevent mistakes)
vim.o.confirm = true

-- Disable swap files to prevent annoying errors
vim.opt.swapfile = false

-- Snappy escape
vim.o.ttimeoutlen = 1

-- Vim diagnostics
vim.diagnostic.config({
	underline = false,       -- don't underline errors
	severity_sort = true,    -- show most severe error first
	update_in_insert = false, -- don't update while typing
	float = { source = 'if_many' }, -- nicer look for floats and show source if multiple sources (ex. ruff and ty)
	jump = { on_jump = true }, -- automatically open the diagnostic float if you jump with [d ]d
})


-- Highlight yanks
vim.api.nvim_create_autocmd('TextYankPost', {
	group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
	callback = function() vim.highlight.on_yank({ timeout = 300 }) end,
})


-- Sync vim and system clipboards
vim.schedule(function()
	local is_ssh = vim.env.SSH_TTY or vim.env.SSH_CONNECTION

	if is_ssh then
		vim.g.clipboard = "osc52"
		vim.opt.clipboard = ""
	else
		vim.g.clipboard = nil
		vim.opt.clipboard = "unnamedplus"
	end
end)
