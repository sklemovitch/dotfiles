local function actThenFinal(act, final, mode)
  vim.api.nvim_feedkeys(vim.v.count1..act, mode, true)
  vim.api.nvim_feedkeys(final, mode, true)
end

vim.g.mapleader = " "
vim.g.maplocalleader = ","

vim.keymap.set('n', 'j', function() actThenFinal('j', "zz", 'n') end)
vim.keymap.set('n', 'k', function() actThenFinal('k', "zz", 'n') end)

vim.keymap.set('n', "<leader>L", ":Lazy<enter>", {desc="Open lazy.nvim menu", silent = true})

vim.keymap.set('n', "<leader>o", vim.diagnostic.open_float, {desc = "Open Diagnostic Information"})
vim.keymap.set('n', "<leader>j", vim.diagnostic.goto_next, {desc = "Move to next diagnostic message"})
vim.keymap.set('n', "<leader>k", vim.diagnostic.goto_prev, {desc = "Move to previous diagnostic message"})

vim.keymap.set({'i', 's'}, "<C-h>", function() vim.snippet.jump(-1) end, {desc = "Move to previous diagnostic message"})
vim.keymap.set({'i', 's'}, "<C-l>", function() vim.snippet.jump(1) end, {desc = "Move to next diagnostic message"})

vim.keymap.set({'i', 'n', 's'}, "<Tab>", function(fallback)
  if require("cmp").visible() then
    require("cmp").select_next_item()
  elseif vim.api.nvim_get_mode().mode ~= "i" then
    vim.cmd("bnext")
  else
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Tab>", true, false, true), "n", true)
  end
end, 
{desc = "Next autocomplete suggestion or buffer"})

vim.keymap.set({'i', 'n', 's'}, "<S-Tab>", function(fallback)
  if require("cmp").visible() then
    require("cmp").select_prev_item()
  elseif vim.api.nvim_get_mode().mode ~= "i" then
    vim.cmd("bprev")
  else
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Tab>", true, false, true), "n", true)
  end
end, 
{desc = "Previous autocomplete suggestion or buffer"})

vim.keymap.set('n', "<leader>i", vim.lsp.buf.hover, {desc = "Open function documentation"})
vim.keymap.set('n', "gD", vim.lsp.buf.declaration, {desc = "Open function declaration"})
vim.keymap.set('n', "gd", vim.lsp.buf.definition, {desc = "Open function definition"})

vim.keymap.set('n', "<leader>n", ":enew<Enter>", {desc="Open new buffer"})
vim.keymap.set('n', "<Tab>", ":bnext<Enter>")
vim.keymap.set('n', "<S-Tab>", ":bprev<Enter>")

vim.keymap.set('v', "gx", function()
  local targetFilePath = vim.fn.expand("<cfile>")
  local curBufPath = vim.fn.expand("%:p:h")

  local targetPath = curBufPath..'/'..targetFilePath
  vim.notify(targetPath)
  vim.fn.jobstart({"xdg-open", targetPath}, {detach = true})
end)
