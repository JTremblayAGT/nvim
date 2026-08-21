return {
  {
    dir = "~/Projects/Merlin/treesitter",
    name = "merlin",
    build = "tree-sitter generate && tree-sitter build -o parser/merlin.so",
    config = function()
      vim.filetype.add({ extension = { mln = "merlin" } })
      -- LazyVim only starts treesitter for parsers in nvim-treesitter's
      -- install dir, which this parser isn't in -- start it ourselves.
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("merlin_treesitter", { clear = true }),
        pattern = "merlin",
        callback = function(ev)
          pcall(vim.treesitter.start, ev.buf, "merlin")
        end,
      })
      -- cover buffers that already got their filetype before this ran
      for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if vim.bo[buf].filetype == "merlin" then
          pcall(vim.treesitter.start, buf, "merlin")
        end
      end
    end,
  },
}
