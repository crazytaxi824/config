local hl = {
  -- base color
  default = {
    ctermfg=Colors.g244.c, fg=Colors.g244.g,
    -- ctermbg=Colors.black.c, bg=Colors.black.g,
  },
  selected = {
    ctermfg=Colors.gold_fn.c, fg=Colors.gold_fn.g,
    ctermbg=Colors.g237.c, bg=Colors.g237.g,
    -- bold = true,
  },

  -- override base color
  index = {
    ctermfg=Colors.white.c, fg=Colors.white.g,
  },
  prefix = {
    ctermfg=Colors.g240.c, fg=Colors.g240.g,
    -- bold = false,
  },
  indicator = {
    ctermfg=Colors.cyan.c, fg=Colors.cyan.g,
  },
  modified = {
    ctermfg=Colors.cyan.c, fg=Colors.cyan.g,
    -- bold = true,
  },

  diagnostic_error = vim.tbl_extend('force', Highlights.DiagnosticError, { bold=true }),
  diagnostic_warn  = vim.tbl_extend('force', Highlights.DiagnosticWarn,  { bold=true }),
  diagnostic_info  = vim.tbl_extend('force', Highlights.DiagnosticInfo,  { bold=true }),
  diagnostic_hint  = vim.tbl_extend('force', Highlights.DiagnosticHint,  { bold=true }),
}

-- default color for current winbar: filepath
vim.api.nvim_set_hl(0, "MyWinBarLineBufferSelected",  hl.selected)
-- indicate current buffer in current window
vim.api.nvim_set_hl(0, "MyWinBarLineBufferSelectedIndicator", vim.tbl_extend('force', hl.selected, hl.indicator))
-- winbar index: 1, 2, 3 ...
vim.api.nvim_set_hl(0, "MyWinBarLineBufferSelectedIndex", hl.selected)
-- filepath prefix
vim.api.nvim_set_hl(0, "MyWinBarLineBufferSelectedPrefix", vim.tbl_extend('force', hl.selected, hl.prefix))
-- buffer is modified or not
vim.api.nvim_set_hl(0, "MyWinBarLineBufferSelectedModified", vim.tbl_extend('force', hl.selected, hl.modified))
-- diagnostic severity
vim.api.nvim_set_hl(0, "MyWinBarLineBufferSelectedSeverity_1", vim.tbl_extend('force', hl.selected, hl.diagnostic_error))
vim.api.nvim_set_hl(0, "MyWinBarLineBufferSelectedSeverity_2", vim.tbl_extend('force', hl.selected, hl.diagnostic_warn))
vim.api.nvim_set_hl(0, "MyWinBarLineBufferSelectedSeverity_3", vim.tbl_extend('force', hl.selected, hl.diagnostic_info))
vim.api.nvim_set_hl(0, "MyWinBarLineBufferSelectedSeverity_4", vim.tbl_extend('force', hl.selected, hl.diagnostic_hint))


vim.api.nvim_set_hl(0, "MyWinBarLineBuffer", hl.default)
vim.api.nvim_set_hl(0, "MyWinBarLineBufferIndicator", vim.tbl_extend('force', hl.default, hl.indicator))
vim.api.nvim_set_hl(0, "MyWinBarLineBufferIndex", vim.tbl_extend('force', hl.default, hl.index))
vim.api.nvim_set_hl(0, "MyWinBarLineBufferPrefix", vim.tbl_extend('force', hl.default, hl.prefix))
vim.api.nvim_set_hl(0, "MyWinBarLineBufferModified", vim.tbl_extend('force', hl.default, hl.modified))
vim.api.nvim_set_hl(0, "MyWinBarLineBufferSeverity_1", vim.tbl_extend('force', hl.default, hl.diagnostic_error))
vim.api.nvim_set_hl(0, "MyWinBarLineBufferSeverity_2", vim.tbl_extend('force', hl.default, hl.diagnostic_warn))
vim.api.nvim_set_hl(0, "MyWinBarLineBufferSeverity_3", vim.tbl_extend('force', hl.default, hl.diagnostic_info))
vim.api.nvim_set_hl(0, "MyWinBarLineBufferSeverity_4", vim.tbl_extend('force', hl.default, hl.diagnostic_hint))



