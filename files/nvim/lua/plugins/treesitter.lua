-- Customize Treesitter

---@type LazySpec
return {
  "nvim-treesitter/nvim-treesitter",
  build = function()
    -- Custom build function to avoid --no-bindings issue
    local ts_install = require "nvim-treesitter.install"
    ts_install.compilers = { "clang", "gcc" }
  end,
  opts = {
    ensure_installed = {
      "lua",
      "vim",
      "bibtex",
      -- "latex",
      -- add more arguments for adding more treesitter parsers
    },
    auto_install = false,
  },
}
