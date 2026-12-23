-- Copy to clipboard shortcuts
vim.keymap.set('n', '<leader>cp', function()
  local path = vim.fn.expand('%:p')
  vim.fn.setreg('+', path)
  vim.notify('Copied: ' .. path)
end, { desc = 'Copy absolute path' })

vim.keymap.set('n', '<leader>cr', function()
  local path = vim.fn.expand('%')
  vim.fn.setreg('+', path)
  vim.notify('Copied: ' .. path)
end, { desc = 'Copy relative path' })

-- Show diagnostics
vim.keymap.set('n', '<leader>D', vim.diagnostic.open_float, { desc = 'Show diagnostics' })

-- Easily move between windows
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Better command line movements
vim.keymap.set('c', '<C-b>', '<Left>')
vim.keymap.set('c', '<C-f>', '<Right>')
vim.keymap.set('c', '<C-a>', '<Home>')
vim.keymap.set('c', '<C-e>', '<End>')
vim.keymap.set('c', '<M-b>', '<S-Left>')
vim.keymap.set('c', '<M-f>', '<S-Right>')

local function select_dap_config()
  local dap = require('dap')
  local bufnr = vim.api.nvim_get_current_buf()
  local configs = {}
  local provider_keys = vim.tbl_keys(dap.providers.configs)
  table.sort(provider_keys)
  for _, provider in ipairs(provider_keys) do
    local provider_configs = dap.providers.configs[provider](bufnr)
    if vim.islist(provider_configs) then
      vim.list_extend(configs, provider_configs)
    end
  end
  if #configs == 0 then
    vim.notify('No DAP configuration found', vim.log.levels.INFO)
    return
  end
  vim.ui.select(configs, {
    prompt = 'Select DAP configuration',
    format_item = function(config)
      return config.name
    end,
  }, function(config)
    if config then
      dap.run(config)
    end
  end)
end

-- Menú <Space> estilo Helix (which-key).
-- which-key se instala en plugins.lua (vim.pack.add), que corre después de este archivo,
-- por eso la configuración va en vim.schedule y los mapeos usan funciones perezosas.
vim.schedule(function()
  local wk = require('which-key')
  wk.setup({ preset = 'helix' })
  wk.add({
    { '<leader>c', group = 'Copy' },
    { '<leader>f', group = 'File' },
    { '<leader>g', group = 'Git' },
    { '<leader>r', group = 'Review (diff)' },
    { '<leader>w', group = 'Window' },
    { '<leader>G', group = 'Debug' },
  })
end)

-- Helix: f / e / . / j / s / S / a / ' / ? / h / k
vim.keymap.set('n', '<leader>f', '<cmd>FzfLua files<cr>', { desc = 'Open file picker' })
vim.keymap.set('n', '<leader>e', function() require('oil').open(vim.fn.getcwd()) end,
  { desc = 'Open file explorer in workspace root' })
vim.keymap.set('n', '<leader>.', function() require('oil').open() end,
  { desc = "Open file explorer at current buffer's directory" })
vim.keymap.set('n', '<leader>j', '<cmd>FzfLua jumps<cr>', { desc = 'Open jumplist picker' })
vim.keymap.set('n', '<leader>s', '<cmd>FzfLua lsp_document_symbols<cr>',
  { desc = 'Open symbol picker from LSP' })
vim.keymap.set('n', '<leader>S', '<cmd>FzfLua lsp_live_workspace_symbols<cr>',
  { desc = 'Open workspace symbol picker from LSP' })
vim.keymap.set('n', "<leader>'", '<cmd>FzfLua resume<cr>', { desc = 'Open last picker' })
vim.keymap.set('n', '<leader>a', function() require('fzf-lua').lsp_code_actions() end,
  { desc = 'Perform code action' })
vim.keymap.set('n', '<leader>h', function() require('fzf-lua').lsp_references() end,
  { desc = 'Select symbol references' })
vim.keymap.set('n', '<leader>k', vim.lsp.buf.hover, { desc = 'Show docs for item under cursor' })
vim.keymap.set('n', '<leader>?', '<cmd>FzfLua commands<cr>', { desc = 'Open command palette' })

-- Helix: y / Y / p / P / R (portapapeles del sistema)
vim.keymap.set({ 'n', 'x' }, '<leader>y', '"+y', { desc = 'Yank selections to clipboard' })
vim.keymap.set('n', '<leader>Y', '"+yy', { desc = 'Yank line to clipboard' })
vim.keymap.set('n', '<leader>p', '"+p', { desc = 'Paste clipboard after selections' })
vim.keymap.set('n', '<leader>P', '"+P', { desc = 'Paste clipboard before selections' })
vim.keymap.set('x', '<leader>R', '"_d"+P', { desc = 'Replace selections by clipboard content' })

-- Helix: w (Window)
vim.keymap.set('n', '<leader>wh', '<C-w>h', { desc = 'Move focus left' })
vim.keymap.set('n', '<leader>wj', '<C-w>j', { desc = 'Move focus down' })
vim.keymap.set('n', '<leader>wk', '<C-w>k', { desc = 'Move focus up' })
vim.keymap.set('n', '<leader>wl', '<C-w>l', { desc = 'Move focus right' })
vim.keymap.set('n', '<leader>wv', '<C-w>v', { desc = 'Vertical split' })
vim.keymap.set('n', '<leader>ws', '<C-w>s', { desc = 'Horizontal split' })
vim.keymap.set('n', '<leader>wo', '<C-w>o', { desc = 'Close other windows' })
vim.keymap.set('n', '<leader>wq', '<C-w>q', { desc = 'Close window' })


-- Helix: Debug (<leader>G)
local dap_maps = {
  { 'A', select_dap_config, desc = 'Select DAP Configuration' },
  { 'b', function() require('dap').toggle_breakpoint() end, 'Toggle Breakpoint' },
  { 'B', function()
    require('dap').list_breakpoints(); vim.cmd('copen')
  end, 'List Breakpoints' },
  { 'c', function() require('autodap').continue() end, 'Run/Continue' },
  { 'C', function() require('dap').run_to_cursor() end, 'Run to Cursor' },
  { 'g', function() require('dap').goto_() end, 'Go to Line (No Execute)' },
  { 'i', function() require('dap').step_into() end, 'Step Into' },
  { 'I', '<cmd>DapImageView<cr>', 'View Variable as Image' },
  { 'j', function() require('dap').down() end, 'Down' },
  { 'k', function() require('dap').up() end, 'Up' },
  { 'l', function() require('dap').run_last() end, 'Run Last' },
  { 'o', function() require('dap').step_out() end, 'Step Out' },
  { 'O', function() require('dap').step_over() end, 'Step Over' },
  { 'P', function() require('dap').pause() end, 'Pause' },
  { 'r', function() require('dapui').float_element('repl', { enter = true }) end, 'Toggle REPL' },
  { 's', function() require('dap').session() end, 'Session' },
  { 'v', function() require('dapui').float_element('scopes', { enter = true }) end, 'DAP Scopes / Variables' },
  { 'T', function() require('dapui').float_element('stacks', { enter = true }) end, 'DAP Threads / Call Stack' },
  { 't', function() require('dap').terminate() end, 'Terminate' },
  { 'h', function() require('dapui').eval() end, 'DAP Hover' },
  { 'u', function() require('dapui').toggle() end, 'DAP View Toggle' },
  { 'w', function() require('dapui').eval() end, 'DAP Watch Selection', 'x' },
}

for _, m in ipairs(dap_maps) do
  vim.keymap.set(m[4] or 'n', '<leader>G' .. m[1], m[2], { desc = m[3] })
end

-- Git
vim.keymap.set('n', '<leader>gg', function()
  local file = vim.api.nvim_buf_get_name(0)
  local dir = (file ~= '' and vim.fs.dirname(file)) or vim.uv.cwd()
  local toplevel = vim.trim(vim.fn.system({ 'git', '-C', dir, 'rev-parse', '--show-toplevel' }))
  if vim.v.shell_error == 0 then
    require('neogit').open({ cwd = toplevel })
  else
    require('neogit').open()
  end
end, { desc = 'Open Neogit (current git project)' })

vim.keymap.set({ 'n', 'v' }, '<leader>gy', '<cmd>GitLink<cr>', { desc = 'Copy git remote link' })
vim.keymap.set({ 'n', 'v' }, '<leader>gY', '<cmd>GitLink!<cr>',
  { desc = 'Open git remote link in browser' })
