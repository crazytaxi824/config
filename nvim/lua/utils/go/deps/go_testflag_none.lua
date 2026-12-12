-- `go test -v -run/-bench "..." local/src/color`

local utils = require("utils.go.deps.utils")


-- go test cmd
local go_test = {'go', 'test', '-count=1', '-v'}


---@type GoTestFlagDict
local M = {
  list = { 'none' },

  flags = {
    none = {
      desc = '[No Extra Flag]',

      term_opts = function(opts)
        ---@type string[]
        local cmd = {}
        vim.list_extend(cmd, go_test)
        vim.list_extend(cmd, utils.mode_args(opts))

        return cmd, {
          cwd = opts.go_list.Root,
        }
      end,
    }
  }
}

return M

