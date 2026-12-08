vim.lsp.config["lua-lsp"] = {
  cmd = {"lua-language-server"},
  filetypes = {"lua"},
}
vim.lsp.enable("lua-lsp")

vim.lsp.config["c-lsp"] = {
  cmd = {"clangd", "--background-index"},
  filetypes = {"c", "cpp"},
  root_markers = {"compile_commands.json", ".git"}
}
vim.lsp.enable("c-lsp")

vim.lsp.config["jdtls"] = {
  cmd = {"jdtls"},
  filetypes = {"java"},
}
vim.lsp.enable("jdtls")

vim.lsp.config["zls"] = {
  cmd = {"zls"}, 
  filetypes = {"zig", "zon"},
}
vim.lsp.enable("zls")

vim.lsp.config["rack"] = {
  cmd = {"racket", "-l", "racket-langserver"},
  filetypes = {"racket"},
}
vim.lsp.enable("rack")
