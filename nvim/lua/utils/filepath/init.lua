local M = {
  n_jump = require('utils.filepath.jump_to_file').n_jump_cWORD,
  v_jump = require('utils.filepath.jump_to_file').v_jump_selected,
}

-- 给 bufnr 设置 filepath highlight
--
---@param bufnr integer
M.auto_hl_current_line = function(bufnr)
  local fp_hl = require('utils.filepath.highlight')
  local fp_jump = require('utils.filepath.jump_to_file')

  local gid = vim.api.nvim_create_augroup('my_filepath_highlight_' .. bufnr, { clear=true })

  -- autocmd highlight filepath under cursor
  vim.api.nvim_create_autocmd({"CursorHold"}, {
    group = gid,
    buffer = bufnr,
    callback = function(args)
      fp_hl.highlight_filepath()
    end,
    desc = "highlight filepath under cursor",
  })

  -- clear highlight when cursor leave buffer.
  vim.api.nvim_create_autocmd({"BufLeave"}, {
    group = gid,
    buffer = bufnr,
    callback = function(args)
      fp_hl.highlight_clear_cache()
    end,
    desc = "clear highlight when cursor leave buffer",
  })

  vim.api.nvim_create_autocmd("BufWipeout", {
    group = gid,
    buffer = bufnr,
    once = true,
    callback = function()
      fp_hl.highlight_clear_cache()
      vim.api.nvim_del_augroup_by_id(gid)
    end,
    desc = "delete filepath highlight group",
  })

  -- set keymap jump to file/dir
  local opts = { buffer = bufnr, silent = true, desc = "filepath: Jump to file" }
  vim.keymap.set('n', '<S-CR>', function() fp_jump.n_jump_cWORD() end, opts)
end

return M
