---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    options = {
      opt = {
        background = "light",
        clipboard = "unnamedplus",
        relativenumber = true,
        wrap = false,
      },
    },
    treesitter = {
      highlight = true,
      indent = true,
      auto_install = false,
      ensure_installed = {
        "c", "cpp", "cmake", "python", "markdown", "markdown_inline",
        "bash", "lua", "json", "toml",
      },
    },
  },
}
