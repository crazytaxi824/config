local M = {}


local fill_bg = { underline = true, sp=Colors.green_bg.g }
local fill_fg = vim.tbl_extend('force', { fg=Colors.g242.g }, fill_bg)
local sel_bg = vim.tbl_extend('force', { bg=Colors.green_bg.g }, fill_bg)
local sel_fg = vim.tbl_extend('force', { fg=Colors.black.g, bold=true }, sel_bg)
local sep = vim.tbl_extend('force', { fg=Colors.g240.g }, fill_bg)

vim.api.nvim_set_hl(0, "TabLine", fill_fg)
vim.api.nvim_set_hl(0, "TabLineFill", fill_bg)
vim.api.nvim_set_hl(0, "TabLineSel", sel_fg)
vim.api.nvim_set_hl(0, "TabLineSelFill", sel_bg)
vim.api.nvim_set_hl(0, "TabLineSeparator", sep)


function M.custom_tabline()
  local tabs = vim.api.nvim_list_tabpages()
  local current = vim.fn.tabpagenr()
  local result = {}

  -- vim.api.nvim_list_tabpages() 返回的列表顺序严格等同于 tabpagenr, 所以这里的 index == tabpagenr()
  for i, tab_id in ipairs(tabs) do
    -- 通过 vim.t.var 获取 tabpage name
    local tab_name = vim.t[tab_id]["my_tabname"] and ' - ' .. vim.t[tab_id]["my_tabname"] or ''

    local fg_hl = i == current and "%#TabLineSel#" or "%#TabLine#"
    local bg_hl = i == current and "%#TabLineSelFill#" or "%#TabLineFill#"

    result[i] = bg_hl .. "%="
      .. fg_hl
      .. "%" .. i .. "T  "   -- 开始 Tab N 的可点击区域
      .. i .. tab_name       -- 显示文本
      .. "  %T"              -- 结束可点击区域
      .. bg_hl
      .. "%="

    if i < #tabs then
      if i+1 ~= current and i~=current then
        result[i] = result[i] .. "%#TabLineSeparator#│"
      else
        result[i] = result[i] .. "%#TabLineSeparator# "
      end
    end
  end

  return table.concat(result) .. "%#TabLineFill#"
end


return M
