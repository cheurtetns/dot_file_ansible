-- if true then return end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- This will run last in the setup process.
-- This is just pure lua so anything that doesn't
-- fit in the normal config locations above can go here

-- Ensure our manually installed TeX Live 2026 is found by vimtex/latexmk,
-- regardless of the PATH inherited from the shell/session that launched nvim.
do
  local texbin = "/usr/local/texlive/2026/bin/x86_64-linux"
  if vim.fn.isdirectory(texbin) == 1 and not string.find(vim.env.PATH or "", texbin, 1, true) then
    vim.env.PATH = texbin .. ":" .. (vim.env.PATH or "")
  end
end

-- WSL clipboard integration via win32yank, so `y`/`p` share the Windows clipboard
if vim.fn.executable "win32yank.exe" == 1 then
  vim.g.clipboard = {
    name = "win32yank",
    copy = {
      ["+"] = "win32yank.exe -i --crlf",
      ["*"] = "win32yank.exe -i --crlf",
    },
    paste = {
      ["+"] = "win32yank.exe -o --lf",
      ["*"] = "win32yank.exe -o --lf",
    },
    cache_enabled = 0,
  }
  vim.opt.clipboard = "unnamedplus"
end

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*",
  callback = function()
    -- Save cursor position
    local cursor_pos = vim.api.nvim_win_get_cursor(0)
    -- Remove trailing whitespace
    vim.cmd [[%s/\s\+$//e]]
    -- Restore cursor position
    vim.api.nvim_win_set_cursor(0, cursor_pos)
  end,
  desc = "Remove trailing whitespace on save",
})
