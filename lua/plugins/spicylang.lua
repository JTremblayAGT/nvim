return {
  {
    dir = "~/Projects/Spicylang2/treesitter",
    name = "spicylang",
    build = "tree-sitter generate && tree-sitter build -o parser/spicylang.so",
    config = function()
      vim.filetype.add({ extension = { spcy = "spicylang" } })
      -- LazyVim only starts treesitter for parsers in nvim-treesitter's
      -- install dir, which this parser isn't in -- start it ourselves.
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("spicylang_treesitter", { clear = true }),
        pattern = "spicylang",
        callback = function(ev)
          pcall(vim.treesitter.start, ev.buf, "spicylang")
        end,
      })
      -- cover buffers that already got their filetype before this ran
      for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if vim.bo[buf].filetype == "spicylang" then
          pcall(vim.treesitter.start, buf, "spicylang")
        end
      end
    end,
  },
}
