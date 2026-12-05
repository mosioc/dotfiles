if vim.fn.has("nvim-0.12") ~= 1 then
  vim.notify("This configuration requires Neovim 0.12 or newer.", vim.log.levels.WARN)
  return
end

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- VS Code Neovim owns the UI, search, LSP and formatting in its host.
if vim.g.vscode then
  vim.opt.ignorecase = true
  vim.opt.smartcase = true
  return
end

require("config.options")
require("config.lazy")
