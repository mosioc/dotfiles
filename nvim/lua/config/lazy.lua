local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath .. "/lua/lazy/init.lua") then
  local output = vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.notify("Could not install lazy.nvim:\n" .. output, vim.log.levels.ERROR)
    return
  end
end

vim.opt.rtp:prepend(lazypath)
require("lazy").setup({
  spec = { { import = "plugins" } },
  -- Only use the plugin specifications in this configuration.
  local_spec = false,
})
