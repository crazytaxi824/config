local cmp_ok, cmp = pcall(require, "blink.cmp")
if not cmp_ok then
  return
end

cmp.setup {
  enabled = function() return not vim.tbl_contains({"dap-repl"}, vim.bo.filetype) end,

  -- luasnip: 'L3MON4D3/LuaSnip'
  -- mini_snippets: 'echasnovski/mini.snippets'
  -- vsnip: 'hrsh7th/vim-vsnip'
  snippets = { preset = 'luasnip' },

  sources = {
    default = { 'snippets', 'lsp', 'buffer', 'path' },
    providers = {
      snippets = {
        score_offset = 99,  -- priority
        max_items = 3,
      },
      lsp = { score_offset = 60 },
      buffer = { max_items = 3 },
    },
  },

  completion = {
    -- full: 保留 cursor 后面的所有内容
    -- prefix: 替换 cursor 后面的 <cword>
    keyword = { range = 'full' },

    accept = {
      -- 在选择 selection 的时候在 func 后面加括号
      -- NOTE: some LSPs may add auto brackets themselves
      auto_brackets = { enabled = true },
    },

    list = {
      selection = {
        preselect = true,   -- 是否默认选择第一个 item
        auto_insert = false, -- 上下移动 cursor 选择时, 是否插入内容
      },
    },

    menu = {
      -- enabled = true,
      -- auto_show = true,

      min_width = 15,
      max_height = 10,

      draw = {
        -- https://cmp.saghen.dev/configuration/completion.html#available-components
        -- kind_icon | kind | label | label_description | source_name | source_id
        -- source_id: 全小写 (lsp, path ...), source_name: (LSP, Path ...)
        columns = { { "kind_icon" }, { "label", "source_id", gap=2 } },

        components = {
          label = {
            -- text = function(ctx)
            --   return ctx.label:gsub("%s*%b().*$", ""):gsub("%(.*$", "")
            -- end,

            width = { fill=true, max=60 },  -- max width for menu window
          },

          source_id = {
            text = function(ctx)
              local s_id = string.format("%-4s", ctx.source_id:sub(1, 4)):gsub(" ", "~")
              return string.format('[%s]', s_id)
            end,
          },
        },
      },
    },

    documentation = {
      -- auto_show = true,

      window = {
        min_width = 10,
        max_width = 80,
        max_height = 20,
        border = {"", "", "", "▕", "", "", "", "▏"},  -- 只显示左右 border, `:help nvim_open_win()`

        direction_priority = {
          menu_north = { "e", "w", "n", "s" },
          menu_south = { "e", "w", "n", "s" },
        },
      },
    },
  },

  keymap = {
    preset = 'default',

    ['<Tab>'] = {
      function(bcmp)
        if bcmp.snippet_active() then
          return bcmp.accept()
        else
          return bcmp.select_and_accept()
        end
      end,
      'snippet_forward',
      'fallback'
    },

    ['<S-Tab>'] = { 'snippet_backward', 'fallback' },

    ['<CR>'] = { 'select_and_accept', 'fallback' },
    ['<ESC>'] = { 'cancel', 'fallback' },
  },

  -- cmdline completion ----------------------------------------------
  cmdline = {
    enabled = true,
    keymap = {
      preset = 'inherit',
      ['<CR>']  = { 'fallback' },

      ['<ESC>'] = {
        function(bcmp)
          -- DOCS: https://github.com/saghen/blink.cmp/blob/main/lua/blink/cmp/init.lua  -- {{{
          -- is_visible(): Checks if the completion menu or ghost text is visible
          -- is_active():  Checks if the completion list is active
          -- is_menu_visible(): Checks if the completion menu (window) is visible
          -- is_documentation_visible(): Checks if the documentation window is visible
          -- is_ghost_text_visible(): Checks if the ghost text is visible
          -- }}}
          if bcmp.is_menu_visible() then  -- bcmp.is_active(), bcmp.
            bcmp.cancel()
          else
            -- 退出 cmdline 模式
            -- VVI: 不能在 cmdline 中使用 'fallback'
            vim.fn.feedkeys(vim.keycode('<C-c>'), 'n')
          end
        end,
      },
    },
    completion = {
      menu = { auto_show = true },
    },
  },

  appearance = {
    -- icons --------------------------------------------------------- {{{
    kind_icons = {
      Text = Nerd_icons.cmp_kind.Text.icon,
      Method = Nerd_icons.cmp_kind.Method.icon,
      Function = Nerd_icons.cmp_kind.Function.icon,
      Constructor = Nerd_icons.cmp_kind.Constructor.icon,

      Field = Nerd_icons.cmp_kind.Field.icon,
      Variable = Nerd_icons.cmp_kind.Variable.icon,
      Property = Nerd_icons.cmp_kind.Property.icon,

      Class = Nerd_icons.cmp_kind.Class.icon,
      Interface = Nerd_icons.cmp_kind.Interface.icon,
      Struct = Nerd_icons.cmp_kind.Struct.icon,
      Module = Nerd_icons.cmp_kind.Module.icon,

      Unit = Nerd_icons.cmp_kind.Unit.icon,
      Value = Nerd_icons.cmp_kind.Value.icon,
      Enum = Nerd_icons.cmp_kind.Enum.icon,
      EnumMember = Nerd_icons.cmp_kind.EnumMember.icon,

      Keyword = Nerd_icons.cmp_kind.Keyword.icon,
      Constant = Nerd_icons.cmp_kind.Constant.icon,

      Snippet = Nerd_icons.cmp_kind.Snippet.icon,
      Color = Nerd_icons.cmp_kind.Color.icon,
      File = Nerd_icons.cmp_kind.File.icon,
      Folder = Nerd_icons.cmp_kind.Folder.icon,
      Reference = Nerd_icons.cmp_kind.Reference.icon,
      Event = Nerd_icons.cmp_kind.Event.icon,
      Operator = Nerd_icons.cmp_kind.Operator.icon,
      TypeParameter = Nerd_icons.cmp_kind.TypeParameter.icon,
    },
    -- }}}
  },
}

-- highlight --------------------------------------------------------------------------------------- {{{
-- kind icons color
vim.api.nvim_set_hl(0, 'BlinkCmpKind', { ctermfg=Colors.g245.c, fg=Colors.g245.g })

vim.api.nvim_set_hl(0, 'BlinkCmpKindKeyword', { link = '@keyword' })
vim.api.nvim_set_hl(0, 'BlinkCmpKindModule',  { link = '@module' })
vim.api.nvim_set_hl(0, 'BlinkCmpKindInterface',     { link = '@type' })
vim.api.nvim_set_hl(0, 'BlinkCmpKindClass',         { link = '@type' })
vim.api.nvim_set_hl(0, 'BlinkCmpKindStruct',        { link = '@type' })
vim.api.nvim_set_hl(0, 'BlinkCmpKindTypeParameter', { link = '@type' })

vim.api.nvim_set_hl(0, 'BlinkCmpKindFunction',    { link = '@function' })
vim.api.nvim_set_hl(0, 'BlinkCmpKindMethod',      { link = '@function' })
vim.api.nvim_set_hl(0, 'BlinkCmpKindConstructor', { link = '@function' })

vim.api.nvim_set_hl(0, 'BlinkCmpKindEnum',       { link = '@variable' })
vim.api.nvim_set_hl(0, 'BlinkCmpKindEnumMember', { link = '@variable' })
vim.api.nvim_set_hl(0, 'BlinkCmpKindVariable',   { link = '@variable' })
vim.api.nvim_set_hl(0, 'BlinkCmpKindConstant',   { link = '@constant' })

vim.api.nvim_set_hl(0, 'BlinkCmpKindField',    { link = '@field' })
vim.api.nvim_set_hl(0, 'BlinkCmpKindProperty', { link = '@property' })

vim.api.nvim_set_hl(0, 'BlinkCmpKindSnippet',  { link = 'WarningMsg' })
vim.api.nvim_set_hl(0, 'BlinkCmpKindFile',     { link = 'Normal' })
vim.api.nvim_set_hl(0, 'BlinkCmpKindFolder',   { link = 'Directory' })
vim.api.nvim_set_hl(0, 'BlinkCmpKindColor',    { link = 'Conditional' })
vim.api.nvim_set_hl(0, 'BlinkCmpKindEvent',    { link = 'Identifier' })

-- source: [lsp], [buff], [path], [snip] icon 颜色
vim.api.nvim_set_hl(0, 'BlinkCmpSource', { ctermfg=Colors.g242.c, fg=Colors.g242.g })

-- Label color
vim.api.nvim_set_hl(0, 'BlinkCmpLabelDetail', { ctermfg=Colors.g245.c, fg=Colors.g245.g })
vim.api.nvim_set_hl(0, 'BlinkCmpLabelMatch', { ctermfg=Colors.magenta.c, fg=Colors.magenta.g, bold=true })

-- }}}



