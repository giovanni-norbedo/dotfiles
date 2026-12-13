require("lazy").setup({
  {
    "AstroNvim/AstroNvim",
    version = "^7",
    import = "astronvim.plugins",
    opts = {
      mapleader = " ",
      maplocalleader = ",",
      icons_enabled = true,
      update_notification = false,
    },
  },
  { import = "plugins" },
}, {
  install = { colorscheme = { "solarized", "habamax" } },
  checker = { enabled = false },
  change_detection = { notify = false },
  performance = {
    rtp = {
      disabled_plugins = { "gzip", "netrwPlugin", "tarPlugin", "tohtml", "zipPlugin" },
    },
  },
})
