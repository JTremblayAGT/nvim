-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Automatically created from a filetype detection

-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

--vim.api.nvim_create_autocmd("BufWritePost", {
--  pattern = "*.cs",
--  callback = function()
--    vim.fn.jobstart({ "dotnet", "format" }, { cwd = vim.fn.expand("%:p:h") })
--  end,
--})

--vim.api.nvim_create_autocmd("FileChangedShell", {
--  callback = function()
--    vim.cmd("let v:fcs_choice = ''")
--  end,
--})

vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    vim.api.nvim_set_hl(0, "NonText", { fg = "#9DA9A0" })
  end,
})

vim.api.nvim_create_autocmd("LspAttach", {
  pattern = "*",
  callback = function()
    vim.api.nvim_set_hl(0, "NonText", { fg = "#9DA9A0" })
  end,
})

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
  pattern = "*",
  callback = function()
    if not vim.bo.diff and vim.fn.mode() ~= "c" then
      vim.cmd("checktime")
    end
  end,
})

vim.api.nvim_create_autocmd("FileChangedShellPost", {
  pattern = "*",
  command = "echohl WarningMsg | echo 'File changed on disk. Buffer reloaded.' | echohl None",
})
