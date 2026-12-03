local status_ok, trouble = pcall(require, "trouble")
if not status_ok then
  return
end

-- `:help trouble.nvim-trouble-configuration`
trouble.setup({
  auto_preview = true, -- automatically open preview when on an item

  keys = {
    -- d = {action=function() end},
  },

  modes = {
    symbols = {
      win = {
        position = "right",
        size = { width = 40 },
      },
      filter = {
        any = {
          kind = {
            "Constant",
            "Variable",

            "Module",
            "Namespace",
            "Package",

            "Class",
            "Struct",
            "Interface",
            "Enum",

            "Field",
            "Property",

            "Method",
            "Function",
            "Constructor",

            "Trait",
          },
        },
      },
    },
  },

  icons = {
    kinds = {
      Array         = " ",
      Boolean       = "󰨙 ",

      Variable      = Nerd_icons.cmp_kind.Variable.icon,
      Constant      = Nerd_icons.cmp_kind.Constant.icon,

      Class         = Nerd_icons.cmp_kind.Class.icon,
      Struct        = Nerd_icons.cmp_kind.Struct.icon,
      Interface     = Nerd_icons.cmp_kind.Interface.icon,
      TypeParameter = Nerd_icons.cmp_kind.TypeParameter.icon,
      Object        = Nerd_icons.cmp_kind.Class.icon,

      Enum          = Nerd_icons.cmp_kind.Enum.icon,
      EnumMember    = Nerd_icons.cmp_kind.EnumMember.icon,
      Field         = Nerd_icons.cmp_kind.Field.icon,
      Property      = Nerd_icons.cmp_kind.Property.icon,

      Method        = Nerd_icons.cmp_kind.Method.icon,
      Function      = Nerd_icons.cmp_kind.Function.icon,
      Constructor   = Nerd_icons.cmp_kind.Constructor.icon,

      Key           = Nerd_icons.cmp_kind.Keyword.icon,
      Module        = Nerd_icons.cmp_kind.Module.icon,
      Package       = Nerd_icons.cmp_kind.Module.icon,
      Namespace     = Nerd_icons.cmp_kind.Module.icon,

      Operator      = Nerd_icons.cmp_kind.Operator.icon,

      Null          = " ",
      String        = Nerd_icons.cmp_kind.Text.icon,
      Number        = "󰎠 ",

      File          = Nerd_icons.cmp_kind.File.icon,
      Event         = Nerd_icons.cmp_kind.Event.icon,
    },
  },
})

-- keymaps ----------------------------------------------------------------------------------------
local opts = { silent=true }
local tree_keymaps = {
  {'n', '<leader>xX', '<cmd>Trouble diagnostics toggle<cr>', opts, 'Diagnostics Project (Trouble)'},
  {'n', '<leader>xx', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', opts, 'Diagnostics Buffer (Trouble)'},
  {'n', '<leader>xL', '<cmd>Trouble loclist toggle<cr>', opts, 'Location List (Trouble)'},
  {'n', '<leader>xQ', '<cmd>Trouble qflist toggle<cr>', opts, 'Quickfix List (Trouble)'},
  {'n', '<leader>xs', '<cmd>Trouble symbols toggle focus=false<cr>', opts, 'Symbols (Trouble)'},
  {'n', '<leader>xl', '<cmd>Trouble lsp toggle<cr>', opts, 'LSP: Definitions / references / ... (Trouble)'},
  {'n', '<S-D-F12>',  '<cmd>Trouble lsp toggle<cr>', opts, 'LSP: Definitions / references / ... (Trouble)'},
}

require('utils.keymaps').set(tree_keymaps, {
  { "<leader>x", group = "Trouble" },
})

