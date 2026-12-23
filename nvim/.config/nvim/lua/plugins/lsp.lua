require('mason').setup()
require('mason-tool-installer').setup({
  ensure_installed = {
    -- LSPs
    'lua-language-server',
    'basedpyright',
    -- 'clangd',
    -- 'neocmakelsp',
    'ruff',
    'json-lsp',
    -- 'marksman',
    -- 'taplo',
    -- 'vtsls',
    -- 'eslint-lsp',
    -- DAPs
    'codelldb',
    -- 'cpptools',
    'debugpy',
    -- Formatters & Linters
    'stylua',
    -- 'clang-format',
    -- 'cmakelang',
    'prettier',
    'shfmt',
    'shellcheck',
    'markdownlint-cli2',
    -- 'golangci-lint',
    -- 'goimports',
    -- 'vue-language-server',
    'dockerfile-language-server',
    -- 'matlab-language-server',
    -- 'gopls'
  },
  auto_update = false,
  run_on_start = true,
})

vim.diagnostic.config({ virtual_text = true })

-- LSP
vim.lsp.enable({
  'basedpyright', -- also $ uv tool install ty@latest
  'ruff', -- also $ uv tool install ruff@latest
  'lua_ls', -- also $ brew install lua-language-server
  'clangd' -- also $ brew install llvm
})
vim.o.signcolumn = 'yes' -- make lsp warnings not widen the gutter
-- Auto-format ("lint") on save (adapted from neovim docs :help auto-format)
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('my.lsp', { clear = true }),
  callback = function(ev)
    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
    if not client:supports_method('textDocument/willSaveWaitUntil')
      and client:supports_method('textDocument/formatting') then
      vim.api.nvim_create_autocmd('BufWritePre', {
        group = vim.api.nvim_create_augroup('my.lsp.fmt', { clear = false }),
        buffer = ev.buf,
        callback = function()
          vim.lsp.buf.format({ bufnr = ev.buf, id = client.id, timeout_ms = 1000 })
        end,
      })
    end
  end,
})
