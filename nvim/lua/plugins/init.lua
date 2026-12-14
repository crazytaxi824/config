-- lazy 主要是一个 安装/管理插件. `:help lazy.nvim.txt`
-- bootstrap --------------------------------------------------------------------------------------- {{{
-- `:help lazy.nvim-🛠️-installation`
local lazydir = vim.fn.stdpath("data") .. "/lazy"
local lazypath = lazydir .. "/lazy.nvim"

-- 以下代码直接使用的 `:help lazy.nvim-🛠️-installation-structured-setup` 文档中的代码
local lazyrepo = "https://github.com/folke/lazy.nvim.git"
if not vim.uv.fs_stat(lazypath) then
  vim.notify("lazy.nvim installation starting ...", vim.log.levels.INFO)
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
  vim.notify("lazy.nvim installation success!", vim.log.levels.INFO)

  -- 检查 plugins 所需的命令行工具套件 make gcc ...
  require("plugins.cmdline_tools_check")
end
vim.opt.rtp:prepend(lazypath)
-- }}}

local lazy_status_ok, lazy = pcall(require, 'lazy')
if not lazy_status_ok then
  return
end


-- `:help lazy.nvim.txt`
-- https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/plugins/editor.lua
-- 如果插件被 require(xxx) or pcall(require, xxx) 会马上加载.
local plugins = {
  {
    "folke/lazy.nvim",
    -- version = "*",
    commit = "306a055",

    -- NOTE: 使用 'event', 'cmd', 'ft', 'keys' 的时候, lazy 默认为 true.
    lazy = false,
  },

  -- Performence & Functions -----------------------------------------------------------------------
  {
    "nvim-lua/plenary.nvim",
    commit = "74b06c6",
    priority = 1000,  -- 只在 lazy=false 的情况下有效. 影响加载顺序, 默认值为 50.

    lazy = false,
  },

  {
    "mason-org/mason.nvim",
    version = "v2.*",
    -- build = ":MasonUpdate", -- :MasonUpdate updates All Registries, NOT packages.
    config = function() require("plugins.settings.mason_tool_installer") end,

    -- VVI: 需要在 vim.env.PATH ($PATH) 中加入 mason.setup({ "install_root_dir" }) 路径
    priority = 999,

    lazy = false,
  },

  {
    "rcarriga/nvim-notify",
    commit = "8701bec",
    config = function() require("plugins.settings.nvim_notify") end,

    event = "VeryLazy",
  },

  {
    "folke/which-key.nvim",
    commit = "3aab214",
    config = function() require("plugins.settings.which_key") end,

    event = "VeryLazy",
  },

  -- Treesitter ------------------------------------------------------------------------------------
  -- Commands for "nvim-treesitter/nvim-treesitter" ---------------------------- {{{
  -- `:help nvim-treesitter-commands`
  -- `:TSInstallInfo`        -- List all installed languages
  -- `:TSInstall {lang}`     -- Install languages
  -- `:TSUninstall {lang}`   -- Uninstall languages
  -- `:TSUpdate`             -- Update the installed languages
  -- `:TSUpdateSync`         -- Update the installed languages synchronously
  -- }}}
  -- DOCS: https://github.com/nvim-treesitter/nvim-treesitter#adding-queries
  -- All queries found in the runtime directories will be combined.
  -- By convention, if you want to write a query, use the `queries/` directory,
  -- but if you want to extend a query use the `after/queries/` directory.
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",  -- VVI: 'master' branch is locked for backward compatibility.
    config = function() require("plugins.settings.treesitter") end,

    lazy = false,
  },

  -- 第一方 module 插件 --
  {
    "nvim-treesitter/nvim-treesitter-context",  -- 顶部显示 cursor 所在 function 的定义.
    config = function() require("plugins.settings.treesitter_ctx") end,
    dependencies = { "nvim-treesitter/nvim-treesitter" },

    event = "VeryLazy",
  },

  -- 第三方 plugin 需要用到 tree-sitter --
  {
    "windwp/nvim-ts-autotag",  -- auto close tag <div></div>
    commit = "d7220b5",
    config = function() require("plugins.settings.treesitter_autotag") end,
    dependencies = { "nvim-treesitter/nvim-treesitter" },

    event = "InsertEnter",
  },

  {
    "lukas-reineke/indent-blankline.nvim",
    version = "*",
    config = function() require("plugins.settings.indentline") end,  -- setup() 设置 use_treesitter = true
    dependencies = { "nvim-treesitter/nvim-treesitter" },

    event = "VeryLazy",
  },

  -- Auto Completion -------------------------------------------------------------------------------
  {
    "saghen/blink.cmp",
    version = "1.*",
    config = function() require("plugins.settings.cmp_blink") end,
    dependencies = {
      "rafamadriz/friendly-snippets",
      "L3MON4D3/LuaSnip",
    },

    event = { "InsertEnter", "CmdlineEnter" },
  },


  -- {
  --   "hrsh7th/nvim-cmp",
  --   commit = "fe29aba",
  --   config = function() require("plugins.settings.cmp_completion") end,
  --   dependencies = {
  --     -- VVI: 只有 "cmp-nvim-lsp" 不需要在 "nvim-cmp" 之后加载, 其他 module 都需要在 "nvim-cmp" 之后再加载, 否则报错.
  --     -- cmp-buffer, cmp-path, cmp-cmdline 加载时会自动 require("nvim-cmp"), 导致 nvim-cmp 提前加载.
  --     "hrsh7th/cmp-nvim-lsp",  -- lsp 提供的代码补全
  --     "hrsh7th/cmp-buffer",  -- 当前 buffer 中有的 word
  --     "hrsh7th/cmp-path",  -- filepath 补全
  --     "hrsh7th/cmp-cmdline", -- command and search 补全
  --
  --     "saadparwaiz1/cmp_luasnip",  -- snippets
  --   },
  --
  --   event = { "InsertEnter", "CmdlineEnter" },
  -- },
  --
  -- -- 以下是 "nvim-cmp" 的 module 插件, 在 nvim-cmp.setup() 中启用的插件.
  -- {
  --   "hrsh7th/cmp-nvim-lsp",  -- LSP source for nvim-cmp
  --   commit = "cd4ee08",
  --
  --   lazy = true,  -- nvim-lspconfig 加载时自动加载. VVI: 必须在 vim.lsp.enable() 之前加载, 否则无法提供代码补全.
  -- },
  --
  -- {
  --   "hrsh7th/cmp-buffer",  -- 当前 buffer 中有的 word
  --   commit = "b74fab3",
  --
  --   lazy = true,  -- nvim-cmp 加载时自动加载.
  -- },
  --
  -- {
  --   "hrsh7th/cmp-path",  -- filepath 补全
  --   commit = "c642487",
  --
  --   lazy = true,  -- nvim-cmp 加载时自动加载.
  -- },
  --
  -- {
  --   "hrsh7th/cmp-cmdline",
  --   commit = "d126061",
  --
  --   lazy = true,  -- nvim-cmp 加载时自动加载.
  -- },
  --
  -- {
  --   "saadparwaiz1/cmp_luasnip",  -- Snippets source for nvim-cmp
  --   commit = "98d9cb5",
  --   dependencies = {"L3MON4D3/LuaSnip"},  -- snippets content
  --
  --   lazy = true,  -- nvim-cmp 加载时自动加载.
  -- },

  {
    "L3MON4D3/LuaSnip", -- snippet engine, for "cmp_luasnip", 会创建几个 [Scratch] buffer
    -- version = "v2.*",
    commit = "8f449f0",
    -- for placeholder transformation
    -- https://code.visualstudio.com/docs/editor/userdefinedsnippets#_variable-transforms
    build = "make install_jsregexp",
    config = function() require("plugins.settings.luasnip_snippets") end,
    dependencies = {"rafamadriz/friendly-snippets"},  -- snippets content

    lazy = true,  -- cmp_luasnip 加载时自动加载.
  },

  {
    "rafamadriz/friendly-snippets",

    lazy = true,  -- LuaSnip 加载时自动加载.
  },

  {
    "windwp/nvim-autopairs",
    commit = "3172f40",
    config = function() require("plugins.settings.autopairs") end,
    -- dependencies = { "hrsh7th/nvim-cmp" },  -- cmp.event:on() 设置.

    event = "InsertEnter",
  },

  -- LSP -------------------------------------------------------------------------------------------
  -- lspconfig && null-ls 两个插件是互相独立的 LSP client, 没有依赖关系.
  {
    "neovim/nvim-lspconfig",  -- 官方 LSP 引擎
    -- commit = "d88ae66",
    config = function() require("lsp.lsp_config") end,
    -- dependencies = {
    --   "hrsh7th/cmp-nvim-lsp",  -- VVI: vim.lsp.enable() 必须在 cmp_nvim_lsp 之后加载, 否则无法提供代码补全.
    -- },

    lazy = false,
  },

  {
    "nvimtools/none-ls.nvim",
    commit = "838f6f9",
    config = function() require("lsp.null_ls") end,
    dependencies = { "nvim-lua/plenary.nvim" },

    event = "VeryLazy",
  },

  {
    "stevearc/conform.nvim",
    commit = "d016443",
    config = function() require("plugins.settings.formatter_conform") end,

    event = "BufWritePre",
    cmd = { "Format", "ToggleAutoFormat" },
  },

  -- File explorer ---------------------------------------------------------------------------------
  {
    "nvim-tree/nvim-tree.lua",
    version = "v1.*",
    config = function() require("plugins.settings.file_tree") end,
    dependencies = { "nvim-tree/nvim-web-devicons" },

    -- VVI: 本文件最后设置: 在 `nvim dir` 直接打开文件夹的时直接加载 nvim-tree.lua.
    keys = {
      { '<S-Tab>',      '<cmd>NvimTreeToggle<CR>',    desc='filetree: toggle' },
      { '<leader><CR>', '<cmd>NvimTreeFindFile!<CR>', desc='filetree: jump to file' },
    },

    lazy = false,
  },

  {
    "nvim-tree/nvim-web-devicons",

    lazy = true, -- dep of nvim-tree & bufferline
  },

  -- Buffer & Status Line --------------------------------------------------------------------------
  -- {
  --   "akinsho/bufferline.nvim",  -- `:help 'tabline'`
  --   tag = "v4.9.1",
  --   config = function() require("plugins.settings.decor_bufferline") end,
  --   dependencies = { "nvim-tree/nvim-web-devicons" },
  --
  --   event = "VeryLazy",
  -- },

  {
    "nvim-lualine/lualine.nvim",  -- `:help 'statusline'`
    commit = "221ce6b",
    config = function() require("plugins.settings.decor_lualine") end,

    event = "VeryLazy",
  },

  -- Debug tools 安装 ------------------------------------------------------------------------------
  {
    "mfussenegger/nvim-dap",  -- core debug tool
    commit = "844fb68",
    config = function() require("plugins.settings.debug.nvim_dap") end,

    cmd = { 'Debug', 'DapToggleBreakpoint', 'DapContinue' },
    keys = {
      { '<F9>', '<cmd>DapToggleBreakpoint<CR>', desc = "Fn 9: debug: Toggle Breakpoint" },
    },
  },

  {
    "nvim-neotest/nvim-nio",
    -- version = "*",
    commit = "edcc181",

    lazy = true,  -- nvim-dap-ui 加载时自动加载.
  },

  {
    "rcarriga/nvim-dap-ui",  -- ui for "nvim-dap"
    commit = "cc9dd33",
    config = function() require("plugins.settings.debug.nvim_dapui") end,
    dependencies = {
      "mfussenegger/nvim-dap",
      "nvim-neotest/nvim-nio",  -- 依赖, 必须安装.
    },

    lazy = true,  -- nvim-dap config 文件中 require dapui.
  },

  -- Useful Tools ----------------------------------------------------------------------------------
  -- 依赖 rg fd, 但不依赖 fzf. 没有 fzf 命令行工具也可以运行.
  -- telescope 的 preview syntax 默认使用的是 treesitter, 如果没有 treesitter 则使用 vim syntax highlights.
  {
    "nvim-telescope/telescope.nvim",
    version = "*",  -- master branch is nightly version.
    config = function() require("plugins.settings.telescope_fzf") end,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope-fzf-native.nvim", -- telescope extension
      "nvim-telescope/telescope-ui-select.nvim",  -- ui
    },

    event = "VeryLazy",
  },

  {
    "nvim-telescope/telescope-fzf-native.nvim",
    commit = "b25b749",
    build = "make",

    lazy = true,  -- telescope 加载时自动加载.
  },

  {
    "nvim-telescope/telescope-ui-select.nvim",
    commit = "6e51d7d",

    lazy = true,  -- telescope 加载时自动加载.
  },

  -- Git
  -- NOTE: gitsigns 会检查 "trouble.nvim" 是否安装, 如果有安装则:
  -- `:Gitsigns setqflist/seqloclist` will open Trouble instead of quickfix or location list windows.
  -- https://github.com/lewis6991/gitsigns.nvim#troublenvim
  {
    "lewis6991/gitsigns.nvim",
    -- version = "v2.*",
    commit = "18afa45",
    config = function() require("plugins.settings.git_signs") end,
    dependencies = { "folke/trouble.nvim" },

    -- `nvim dir` 启动时直接打开 dir 时可能会造成 gitsigns 报错.
    -- 根据测试情况选择 VeryLazy 或者 BufReadPre, BufNewFile ...
    event = "VeryLazy",
  },

  -- markdown, VVI: 安装 preview 插件后需要一段时间来执行 vim.fn["mkdp#util#install"]() 如果无法运行可以重装该插件.
  {
    "iamcco/markdown-preview.nvim",
    commit = "a923f5f",

    -- VVI: 每次 Update 后需要重新执行 `lua vim.fn["mkdp#util#install"]()` or `call mkdp#util#install()`
    build = function()
      -- 先 load 才能执行下面的 install()
      lazy.load({ plugins = { "markdown-preview.nvim" }})
      vim.fn["mkdp#util#install"]()
    end,

    config = function()
      -- 根据 markdown template css 渲染页面
      local css_path = vim.fn.stdpath("config") .. "/lua/plugins/settings/my_md_template.css"
      if vim.uv.fs_stat(css_path) then
        vim.g.mkdp_markdown_css = css_path
      end
    end,

    -- NOTE: 无法使用 cmd = { "MarkdownPreview", "MarkdownPreviewStop", "MarkdownPreviewToggle" }, 作为加载条件.
    ft = { "markdown" },  -- markdown-preview 加载时间 < 1ms
  },

  {
    "folke/trouble.nvim",
    commit = "2013559",
    config = function() require("plugins.settings.trouble_list") end,

    event = "VeryLazy",
  },

  -- AI ------------------------------------------------------------------------ {{{
  -- https://docs.github.com/en/copilot/getting-started-with-github-copilot
  -- {
  --   "github/copilot.vim",
  --   config = function()  -- {{{
  --     -- VVI: `:help g:copilot_node_command`, using node@18 or above.
  --     -- 安装指定的 nodejs 版本. `brew install node@20`
  --     local node_path = "/opt/homebrew/opt/node@20/bin/node"
  --
  --     -- check node cmd existence
  --     if not vim.uv.fs_stat(node_path) then
  --       Notify(string.format("'%s' is NOT Exist", node_path), "WARN", {title = "github/copilot", timeout = false})
  --       return
  --     end
  --
  --     vim.g.copilot_node_command = node_path
  --   end,
  --   -- }}}
  --
  --   cmd = { "Copilot" },  -- `:Copilot setup`, `:Copilot enable`, `:help copilot` 查看可用命令.
  -- },

  -- https://github.com/jellydn/lazy-nvim-ide/blob/main/lua/plugins/extras/copilot-chat-v2.lua
  -- {
  --   "CopilotC-Nvim/CopilotChat.nvim",
  --   -- tag = "v4.3.1",
  --   commit = "f1d6bb5",
  --   dependencies = {
  --     "nvim-telescope/telescope.nvim",
  --     "nvim-telescope/telescope-ui-select.nvim",
  --     "nvim-lua/plenary.nvim",
  --   },
  --   config = function() require("plugins.settings.ai_copilotchat") end,
  --
  --   cmd = { "CopilotChat" },
  -- },
  -- }}}

  -- recommanded plugins ------------------------------------------------------- {{{
  -- {
  --   "ibhagwan/fzf-lua",
  --   dependencies = { "nvim-tree/nvim-web-devicons" },
  --   config = function()
  --     require('fzf-lua').setup({
  --       fzf_opts = {
  --         ["--no-header"] = true,  -- zshrc 中设置了 header, 这里取消.
  --         -- ["--header"] = "ABC",
  --       },
  --     })
  --     -- change default UI `:help vim.ui.select`
  --     require('fzf-lua').register_ui_select()
  --   end,
  -- },

  --{"nvim-neo-tree/neo-tree.nvim"},  -- File explorer. nvim-tree.lua 替代
  --{"mfussenegger/nvim-lint"},   -- linter
  --{"Tastyep/structlog.nvim"},   -- log 工具
  --{"rebelot/heirline.nvim"},    -- lualine + bufferline 替代
  --{"willothy/nvim-cokeline"},   -- bufferline 替代
  --{"akinsho/toggleterm.nvim"},  -- terminal

  --{"goolord/alpha-nvim"},  -- neovim 启动页面
  --{"ahmedkhalf/project.nvim"},  -- project manager

  --{"p00f/nvim-ts-rainbow"},  -- rainbow 括号颜色, treesitter 插件. NOTE: 严重拖慢文件打开速度.
  -- }}}
}

-- lazy.nvim settings
local opts = {
  root = lazydir, -- directory where plugins will be installed
  lockfile = vim.fn.stdpath("config") .. "/lazy-lock.json", -- lockfile generated after running update.
  defaults = {
    lazy = false, -- should plugins be lazy-loaded?
  },
  rocks = {
    enabled = false, -- luarocks disabled.
  },
  install = {
    missing = false, -- auto install missing plugins
  },
  ui = {
    border = Nerd_icons.border,
    backdrop = 100,  -- 会造成底层 window 颜色变深
    size = {
      width  = 0.6,  -- mason/lazy 尽量设置为相同
      -- height = 0.75,
    },
    icons = {
      list = { "" }
    },
  },
}

-- NOTE: 用于批量检查 plugins 升级
-- for _, p in ipairs(plugins) do
--   p.commit = nil
--   p.tag, p.version = nil, nil
--   p.lazy = false
-- end

lazy.setup(plugins, opts)



