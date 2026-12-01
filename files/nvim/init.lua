-- This file simply bootstraps the installation of Lazy.nvim and then calls other files for execution
-- This file doesn't necessarily need to be touched, BE CAUTIOUS editing this file and proceed at your own risk.
-- XDG_RUNTIME_DIR may point to a missing dir (e.g. WSL), which prevents nvim from starting
-- its RPC server (breaks :restart and presence.nvim). Fall back to a private temp dir.
do
  local run = vim.env.XDG_RUNTIME_DIR
  if not run or vim.fn.isdirectory(run) == 0 then
    run = ("/tmp/nvim-runtime-%d"):format((vim.uv or vim.loop).getuid())
    vim.fn.mkdir(run, "p", "0700")
    vim.env.XDG_RUNTIME_DIR = run
  end
  if vim.v.servername == "" then pcall(vim.fn.serverstart) end
end

local lazypath = vim.env.LAZY or vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not (vim.env.LAZY or (vim.uv or vim.loop).fs_stat(lazypath)) then
  -- stylua: ignore
  local result = vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
  if vim.v.shell_error ~= 0 then
    -- stylua: ignore
    vim.api.nvim_echo({ { ("Error cloning lazy.nvim:\n%s\n"):format(result), "ErrorMsg" }, { "Press any key to exit...", "MoreMsg" } }, true, {})
    vim.fn.getchar()
    vim.cmd.quit()
  end
end

vim.opt.rtp:prepend(lazypath)

-- validate that lazy is available
if not pcall(require, "lazy") then
  -- stylua: ignore
  vim.api.nvim_echo({ { ("Unable to load lazy from: %s\n"):format(lazypath), "ErrorMsg" }, { "Press any key to exit...", "MoreMsg" } }, true, {})
  vim.fn.getchar()
  vim.cmd.quit()
end

require "lazy_setup"
require "polish"
