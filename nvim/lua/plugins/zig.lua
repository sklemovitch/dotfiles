-- Since zls doesn't have the capabilitiy to analyze the buffer beyond basic errors, it uses the zig compiler to semantically check the file.
-- Because of that, errors in your buffer only update after you save the file, even if you change the buffer.
-- To get around that, the following autocmds turn off the errors when changes have been made and only show the errors after a save.
vim.api.nvim_create_autocmd({"TextChanged", "TextChangedI"},{
  pattern = {"*.zig", "*.zon"},
  callback = function(ev)
    vim.diagnostic.config({
      virtual_text = false,
      underline = false,
      signs = false,
    })
  end
})
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = {"*.zig", "*.zon"},
  callback = function(ev)
    vim.lsp.buf.format()
    vim.diagnostic.config({
      virtual_text = true,
      underline = true,
      signs = true,
    })
  end
})
-- Allows zls to detect file changes
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.workspace.didChangeWatchedFiles.dynamicRegistration = true
vim.lsp.config["zls"] = {
  cmd = {"zls"}, 
  filetypes = {"zig", "zon"},
  settings = {
    zls = {
      semantic_tokens = "full",
      enable_build_on_save = true,
      inlay_hints = true,
      zig_lib_path = "/usr/lib/zig/"
    },
  },
}
vim.lsp.enable("zls")
return {}
