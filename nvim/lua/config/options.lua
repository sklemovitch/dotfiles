vim.opt.foldmethod = "indent"
vim.opt.termguicolors = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.wrap = false 
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.g.autoformat = false
vim.opt.hlsearch = false
vim.diagnostic.config({
  virtual_text = true
})
vim.lsp.inlay_hint.enable()
vim.opt.list = true
vim.opt.listchars = { trail = '·' }
