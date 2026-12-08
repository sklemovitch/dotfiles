local ht = require('haskell-tools')
vim.treesitter.start()
local bufnr = vim.api.nvim_get_current_buf()
local opts = { noremap = true, silent = true, buffer = bufnr, }
local function map(lhs, rhs, desc)
  vim.keymap.set('n', lhs, rhs, { silent = true, buffer = bufnr, desc = desc })
end

map('<localleader>cl', vim.lsp.codelens.run, 'Run Codelens')
map('<localleader>hs', ht.hoogle.hoogle_signature, 'Hoogle Signature')
map('<localleader>ea', ht.lsp.buf_eval_all, 'Evaluate All')
map('<localleader>rr', ht.repl.toggle, 'Toggle REPL')
map('<localleader>rf', function()
  ht.repl.toggle(vim.api.nvim_buf_get_name(0))
end, 'Toggle REPL (Current File)')
map('<localleader>rq', ht.repl.quit, 'Quit REPL')
