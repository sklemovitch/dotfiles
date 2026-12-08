return {
  'isovector/cornelis',
  name = 'cornelis',
  ft = 'agda',
  build = false,
  version = '*',
  dependencies = {
    "neovimhaskell/nvim-hs.vim",
    "kana/vim-textobj-user",
  },
  config = function ()
    vim.keymap.set('n', "<leader>al", ":CornelisLoad<CR>", {desc="Load Cornelis"})
    vim.keymap.set('n', "<leader>ag", ":CornelisGoals<CR>", {desc="(Cornelis) Show goals"})
    vim.keymap.set('n', "<leader>at", ":CornelisTypeInfer<CR>", {desc="(Cornelis) Show type info"})
    vim.keymap.set('n', "<leader>a,", ":CornelisTypeContext<CR>", {desc="(Cornelis) Hole info"})
    vim.keymap.set('n', "<leader>as", ":CornelisMakeCase<CR>", {desc="(Cornelis) Case split"})
    vim.keymap.set('n', "<leader>ar", ":CornelisRefine<CR>", {desc="(Cornelis) Refine goal"})
    
  end
}
