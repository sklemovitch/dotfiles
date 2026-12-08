return {
  "nvim-telescope/telescope.nvim",
  dependencies = {"nvim-lua/plenary.nvim"},
  config = function ()
    vim.notify = require("notify")
    local telescope = require("telescope.builtin")
    vim.keymap.set('n', "<leader>ff", telescope.find_files, {desc="Find file by name"})
    vim.keymap.set('n', "<leader>fg", telescope.live_grep, {desc="Find file by content"})
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "TelescopeResults",
      callback = function ()
        vim.opt.foldenable = false
      end
    })
  end,
}
