---@type LazySpec
return {
  {
    "AstroNvim/astrolsp",
    ---@type AstroLSPOpts
    opts = {
      servers = { "clangd", "pyright", "ruff" },
      formatting = { format_on_save = { enabled = false } },
    },
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = {
      ensure_installed = {},
      auto_update = false,
      run_on_start = false,
    },
  },
}
