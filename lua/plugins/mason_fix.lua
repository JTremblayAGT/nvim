return {
  --{ "mason-org/mason.nvim", version = "^1.0.0" },
  --{ "mason-org/mason-lspconfig.nvim", version = "^1.0.0" },
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = vim.tbl_filter(function(tool)
        return tool ~= "csharpier"
      end, opts.ensure_installed or {})
    end,
  },
}
