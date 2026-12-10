-- 加载 LSP 相关自定义设置
-- 影响 `:LspLog`.
if __Debug._lsp or __Debug._null_ls then
  vim.lsp.log.set_level("DEBUG")
else
  vim.lsp.log.set_level("OFF")
end



