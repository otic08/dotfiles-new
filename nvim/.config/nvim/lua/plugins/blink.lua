local leader = vim.g.mapleader or '\\'
require('blink.cmp').setup({

  keymap = {
    preset = 'default',
  },

  sources = {
    -- default = { 'lsp', 'path', 'snippets', 'buffer', 'org' },

    default = { 'lsp', 'path', 'buffer' },
    -- providers = {
    --     org = { name = "Org", module = "org.completion.blink" },
    -- },
  },

  completion = {
    menu = { border = 'single' },
    documentation = { window = { border = 'single' }, auto_show = true, auto_show_delay_ms = 200 },
    ghost_text = { enabled = true },

  },

  signature = {
    enabled = true,
    window = { border = 'single', show_documentation = true },
  }
})
