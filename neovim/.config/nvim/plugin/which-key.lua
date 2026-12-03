vim.pack.add { 'https://github.com/folke/which-key.nvim' }

require('which-key').setup {
  delay = 500,
  disable = {
    filetypes = { 'fugitive' },
  },
  icons = {
    breadcrumb = '',
    separator = ' ',
    group = '+',
    mappings = false,
  },
  triggers = {
    { '<auto>', mode = 'nxso' },
    { 'U', mode = 'n' },
    { 's', mode = 'nxso' },
  },
}

local wk = require 'which-key'
wk.add {
  { '<leader>c', desc = '+Conflict' },
  { '<leader>f', desc = '+Find', mode = { 'n', 'x' } },
  { '<leader>t', desc = '+Test' },
  { '<leader>g', desc = '+Git' },
  { '<leader>y', desc = '+Yank', mode = { 'n', 'x' } },
  { 'U1', mode = { 'n', 'x' }, desc = '+Line' },
  { 'Uw', mode = { 'n', 'x' }, desc = '+Web' },
}
