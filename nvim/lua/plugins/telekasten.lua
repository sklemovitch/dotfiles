return {
  "nvim-telekasten/telekasten.nvim",
  dependencies = {"nvim-telescope/telescope.nvim"},
  config = function ()
    local telekasten = require("telekasten")
    telekasten.setup({
      home = vim.fn.expand("~/Documents/Notes/"),
    })
    vim.keymap.set('n', "<leader>ft", telekasten.show_tags, {desc="NOTES: Search through all notes by tag"})
    vim.keymap.set('n', "<leader>fn", telekasten.find_notes, {desc="NOTES: Search through all notes by title"})
    vim.keymap.set('n', "<leader>fl", telekasten.show_backlinks, {desc="NOTES: Show notes linking to this one"})
    vim.keymap.set('n', "<leader>ui", telekasten.insert_link, {desc="NOTES: Insert a link to a note"})
    vim.keymap.set('n', "<leader>uf", telekasten.follow_link, {desc="NOTES: Follow a link to a note"})
    vim.keymap.set('n', "<leader>us", telekasten.rename_note, {desc="NOTES: Rename the current note and update links"})
  end
}
