return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  config = function(_, opts)
    require("nvim-treesitter").setup(opts)
    require("nvim-treesitter").install({
      "haskell",
      "bash",
      "cpp",
      "c",
      "html",
      "lua",
      "markdown_inline",
      "markdown",
      "python",
      "query",
      "vimdoc",
      "vim"
    })
  end
}
