-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown", "text" },
  callback = function()
    vim.opt_local.spell = false
  end
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    if vim.bo[args.buf].filetype ~= "python" then
      return
    end
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client then
      return
    end
    client.server_capabilities.documentFormattingProvider = false
    client.server_capabilities.documentRangeFormattingProvider = false
  end,
})

-- editorconfig applies on BufRead, ftplugin on FileType, and which one lands last depends
-- on how the buffer was opened. Several nvim 0.12 runtime ftplugins setlocal shiftwidth
-- unconditionally (ftplugin/yaml.vim forces 2 unless g:yaml_recommended_style is 0), so they
-- can override .editorconfig. shiftwidth is sent as tabSize on LSP formatting requests, which
-- makes the server reindent the whole file on every save.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("editorconfig_last_word", { clear = true }),
  callback = function(args)
    local applied = vim.b[args.buf].editorconfig
    if type(applied) ~= "table" then
      return
    end
    local properties = require("editorconfig").properties
    for opt, val in pairs(applied) do
      local func = properties[opt]
      if func then
        pcall(func, args.buf, val, applied)
      end
    end
  end,
})
