return {
  "MeanderingProgrammer/render-markdown.nvim",
  opts = {
    render_modes = { 'n', 'c', 't' },
    file_types = { 'markdown', 'quarto' },
  },
  config = function ()
    require('render-markdown').setup({
        latex = {
            enabled = true,
            render_modes = false,
            converter = 'latex2text',
            top_pad = 0,
            bottom_pad = 0,
        },
    })
  end,
}
