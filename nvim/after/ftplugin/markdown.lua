vim.treesitter.start()
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.keymap.set('v', "<localleader>t", ":! tr -s \" \" | column -t -s '|' -o '|'<Enter>",
  { buffer = true, desc = "Formats selected markdown table"})
vim.keymap.set('n', "<localleader>y|", "\"+yt|",
  { buffer = true, desc = "Copies until a pipe into plus register"})
