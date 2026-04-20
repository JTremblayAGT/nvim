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
