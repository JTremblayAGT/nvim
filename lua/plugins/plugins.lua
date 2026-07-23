return {
  { "simonl91/fanuc-karel-diagnostics.nvim" },
  { "KnoP-01/vim-tp" },
  { "wannesm/wmnusmv.vim" },
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.cs = {}
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = {
        enabled = true,
      },
      servers = {
        ["*"] = {
          keys = {
            { "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", has = "definition" },
            { "H", "<cmd>lua vim.lsp.buf.hover()<CR>", has = "definition" },
            { "K", false },
          },
        },
        fanuctp = {
          -- server opts here
        },
        pyright = {
          mason = false,
          autostart = false,
        },
        omnisharp = {
          enable_editorconfig_support = true,
          enable_roslyn_analyzers = true,
          organize_imports_on_format = true,
          enable_import_completion = true,
        },
        ruff_lsp = {},
      },
      setup = {
        fanuctp = function(_, opts)
          vim.lsp.config("fanuctp", {
            cmd = {
              "FanucLSP.exe",
            },
            filetypes = {
              "tp",
              "karel",
            },
            root_markers = { ".git", "." },
          })
          vim.lsp.enable("fanuctp")
        end,
      },
    },
  },
  {
    "kylechui/nvim-surround",
    version = "^3.0.0", -- Use for stability; omit to use `main` branch for the latest features
    event = "VeryLazy",
    config = function()
      require("nvim-surround").setup({
        -- Configuration here, or leave empty to use defaults
      })
    end,
  },
  {
    "hrsh7th/nvim-cmp",
    dependencies = { "saadparwaiz1/cmp_luasnip" },
    opts = {
      snippets = {
        expand = function(args)
          require("luasnip").lsp_expand(args.body)
        end,
      },
      sources = {
        { name = "nvim_lsp" },
        { name = "luasnip" },
      },
    },
    {
      "coder/claudecode.nvim",
      dependencies = { "folke/snacks.nvim" },
      opts = {
        terminal_cmd = "claude", -- Point to local installation
        -- Diff Integration
        diff_opts = {
          layout = "vertical", -- "vertical" or "horizontal"
          open_in_new_tab = true,
          keep_terminal_focus = false, -- If true, moves focus back to terminal after diff opens
          hide_terminal_in_new_tab = false,
          on_new_file_reject = "close_window", -- "keep_empty" or "close_window"

          -- Legacy aliases (still supported):
          -- vertical_split = true,
          open_in_current_tab = true,
        },
      },
      config = true,
    },
    {
      "nickjvandyke/opencode.nvim",
      version = "*", -- Latest stable release
      config = function()
        ---@type opencode.Opts
        vim.g.opencode_opts = {
        -- Your configuration, if any; goto definition on the type for details
        }

        vim.o.autoread = true -- Required for `vim.g.opencode_opts.events.reload`

        -- Recommended/example keymaps
        vim.keymap.set({ "n", "x" }, "<leader>oa", function() require("opencode").ask("@this: ") end, { desc = "Ask OpenCode…" })
        vim.keymap.set({ "n", "x" }, "<leader>os", function() require("opencode").select() end,       { desc = "Select OpenCode…" })

        vim.keymap.set({ "n", "x" }, "go",  function() return require("opencode").operator("@this ") end,        { desc = "Append range to OpenCode", expr = true })
        vim.keymap.set("n",          "goo", function() return require("opencode").operator("@this ") .. "_" end, { desc = "Append line to OpenCode", expr = true })

        vim.keymap.set("n", "<S-C-u>", function() require("opencode").command("session.half.page.up") end,   { desc = "Scroll OpenCode up" })
        vim.keymap.set("n", "<S-C-d>", function() require("opencode").command("session.half.page.down") end, { desc = "Scroll OpenCode down" })
      end,
    }
    --{
    --  "milanglacier/minuet-ai.nvim",
    --  config = function()
    --    require("minuet").setup({
    --      virtualtext = {
    --        auto_trigger_ft = {},
    --        keymap = {
    --          -- accept whole completion
    --          accept = "<A-A>",
    --          -- accept one line
    --          accept_line = "<A-a>",
    --          -- accept n lines (prompts for number)
    --          -- e.g. "A-z 2 CR" will accept 2 lines
    --          accept_n_lines = "<A-z>",
    --          -- Cycle to prev completion item, or manually invoke completion
    --          prev = "<A-[>",
    --          -- Cycle to next completion item, or manually invoke completion
    --          next = "<A-]>",
    --          dismiss = "<A-e>",
    --        },
    --      },
    --      provider_options = {
    --        max_tokens = 256,
    --        model = "claude-haiku-4.5",
    --        system = "see [Prompt] section for the default value",
    --        few_shots = "see [Prompt] section for the default value",
    --        chat_input = "See [Prompt Section for default value]",
    --        stream = true,
    --        api_key = "ANTHROPIC_API_KEY",
    --        end_point = "https://api.anthropic.com/v1/messages",
    --        optional = {
    --          -- pass any additional parameters you want to send to claude request,
    --          -- e.g.
    --          -- stop_sequences = nil,
    --        },
    --        -- a list of functions to transform the endpoint, header, and request body
    --        transform = {},
    --      },
    --    })
    --  end,
    --},
  },
  --{
  --  "CopilotC-Nvim/CopilotChat.nvim",
  --  opts = {
  --    model = "claude-sonnet-4.6",
  --  },
  --},
  --{
  --  "zbirenbaum/copilot.lua",
  --  config = function()
  --    require("copilot").setup({
  --      copilot_model = "gpt-41-copilot",
  --    })
  --  end,
  --},
  --{
  --  "nvim-telescope/telescope-project.nvim",
  --  config = function()
  --    require("telescope").extensions.project.project({ manual = true })
  --  end,
  --},
}
