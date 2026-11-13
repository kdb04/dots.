
return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      dashboard = {
        enabled = true,
        width = 60,
        pane_gap = 8,

        preset = {
          keys = {
            { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
            { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
            { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
            { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
            { icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
            { icon = "󰒲 ", key = "L", desc = "Lazy", action = ":Lazy" },
            { icon = " ", key = "q", desc = "Quit", action = ":qa" },
          },
        },

        sections = {
          function()
            local header = [[
██╗  ██╗██████╗ ██████╗
██║ ██╔╝██╔══██╗██╔══██╗
█████╔╝ ██║  ██║██████╔╝
██╔═██╗ ██║  ██║██╔══██╗
██║  ██╗██████╔╝██████╔╝
╚═╝  ╚═╝╚═════╝ ╚═════╝
            ]]

            local lines = vim.split(vim.trim(header), "\n")
            for i, line in ipairs(lines) do
              lines[i] = string.rep(" ", 68) .. line
            end

            return {
              text = { table.concat(lines, "\n"), hl = "header" },
              pane = 1,
            }
          end,
  
          {
            section = "keys",
            pane = 1,
            gap = 1,
            padding = 1,
          },
  
          {
            pane = 2,
            text = "\n\n\n\n\n\n",
          },
  
          {
            pane = 2,
            icon = " ",
            title = "Recent Files",
            section = "recent_files",
            indent = 2,
            padding = 1,
            limit = 9, 
          },
  
          function()
            local text = "Edit · Build · Iterate"
            local width = vim.api.nvim_get_option_value("columns", {})
            local padding = math.max(0, math.floor((width - vim.api.nvim_strwidth(text)) / 2))

            return {
              text = string.rep(" ", padding) .. text,
              pane = 1,
            }
          end,
        },
      },
    },
  },
  {
    "tpope/vim-fugitive",
    event = "VeryLazy",
  },
  {
    "lewis6991/gitsigns.nvim",
    opts = {},
  },
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = true,
  },
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },
  {
    "nvim-tree/nvim-tree.lua",
    opts = function(_, opts)
      opts.filters = opts.filters or {}
      opts.filters.git_ignored = false

      opts.renderer = opts.renderer or {}
      opts.renderer.icons = opts.renderer.icons or {}
      opts.renderer.icons.glyphs = opts.renderer.icons.glyphs or {}

      opts.renderer.highlight_opened_files = "name"

      opts.renderer.icons.glyphs.git = {
        unstaged = "M",
        staged = "A",
        unmerged = "U",
        renamed = "R",
        untracked = "U",
        deleted = "D",
        ignored = "I",
      }

      opts.update_focused_file = {
        enable = true,
        update_root = {
          enable = false,
        }
      }

      return opts
    end,
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  -- {
  -- 	"nvim-treesitter/nvim-treesitter",
  -- 	opts = {
  -- 		ensure_installed = {
  -- 			"vim", "lua", "vimdoc",
  --      "html", "css"
  -- 		},
  -- 	},
  -- },

  {
    "coder/claudecode.nvim",
    dependencies = {
      "folke/snacks.nvim",
    },
    cmd = {
      "ClaudeCode",
      "ClaudeCodeFocus",
      "ClaudeCodeSelectModel",
      "ClaudeCodeAdd",
      "ClaudeCodeSend",
      "ClaudeCodeTreeAdd",
      "ClaudeCodeStatus",
      "ClaudeCodeStart",
      "ClaudeCodeStop",
      "ClaudeCodeOpen",
      "ClaudeCodeClose",
      "ClaudeCodeDiffAccept",
      "ClaudeCodeDiffDeny",
      "ClaudeCodeCloseAllDiffs",
    },
    opts = {
      terminal = {
        provider = "snacks",
        snacks_win_opts = {
          position = "float",
          width = 0.85,
          height = 0.85,
          border = "rounded",
        },
      },
    },
  },
  {
    "vapourismo/terminals.nvim",
    dependencies = { "folke/snacks.nvim" },
    cmd = {
      "TermNew",
      "TermClose",
      "TermPrev",
      "TermNext",
      "TermToggle"
    },
    opts = {
      position = "float",
    },
    config = function(_, opts)
      require("snacks").config.style("terminal", {
        border = "rounded",
      })
      require("terminals").setup(opts)
    end,
  },
  {
    "neovim/nvim-lspconfig",
    lazy = false,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    lazy = false,
    opts = {
    	ensure_installed = {
      		"clangd",
      		"gopls",
      		"jdtls",
      		"pyright",
      		"rust_analyzer",
      		"sqlls",
      		"ts_ls",
      		"lua_ls",
    	},
    	automatic_enable = true,
     },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    branch  = "main",
  },
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    opts = {
      messages = {
        view = "popup",
        view_error = "popup",
        view_warn = "popup",
      },
      presets = {
        command_palette = true,
        long_message_to_split = true,
      },
    },
    dependencies = {
      "MunifTanjim/nui.nvim",
    },
  },
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      options = {
        theme = "auto",
        globalstatus = true,
        component_separators = "",
        section_separators = {
          left = "",
          right = "",
        },
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = {
          { "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
          { "filename", path = 1 },
        },
        lualine_x = {},
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    },
  },
  {
    "esmuellert/codediff.nvim",
    dependencies = {
      "MunifTanjim/nui.nvim",
    },
    cmd = "CodeDiff",
  },
}
