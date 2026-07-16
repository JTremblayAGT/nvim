-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Ensure syntax highlighting is enabled
vim.opt.syntax = "on"
vim.o.tabstop = 4 -- A TAB character looks like 4 spaces
vim.o.expandtab = true -- Pressing the TAB key will insert spaces instead of a TAB character
vim.o.softtabstop = 4 -- Number of spaces inserted instead of a TAB character
vim.o.shiftwidth = 4 -- Number of spaces inserted when indenting
vim.o.clipboard = "unnamedplus" -- use system clipboard (bidirectional)
vim.g.root_spec = { "cwd" }
vim.o.autoread = true -- Automatically read changed files
vim.g.autoformat = false

vim.g.ai_cmp = false
--
-- Check if 'pwsh' is executable and set the shell accordingly
if vim.fn.executable('pwsh') == 1 then
    vim.o.shell = 'pwsh'
else
    vim.o.shell = 'powershell'
end

-- Setting shell command flags
vim.o.shellcmdflag = '-NoLogo -ExecutionPolicy RemoteSigned -Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();$PSDefaultParameterValues[\'Out-File:Encoding\']=\'utf8\';'

-- Setting shell redirection
vim.o.shellredir = '2>&1 | %{ "$_" } | Out-File %s; exit $LastExitCode'

-- Setting shell pipe
vim.o.shellpipe = '2>&1 | %{ "$_" } | Tee-Object %s; exit $LastExitCode'

-- Setting shell quote options
vim.o.shellquote = ''
vim.o.shellxquote = ''

--vim.cmd([[
--	   set noshelltemp
--	   let &shell = 'powershell'
--	   let &shellcmdflag = '-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command '
--	   let &shellcmdflag .= '[Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();'
--	   let &shellcmdflag .= '$PSDefaultParameterValues[''Out-File:Encoding'']=''utf8'';'
--	   let &shellpipe  = '> %s 2>&1'
--	   set shellquote= shellxquote=
--  ]])
