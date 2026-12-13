return {
  {
    "nyoom-engineering/oxocarbon.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "*",
        callback = function()
          local bg = "#000000"
          local groups = {
            "Normal",
            "NormalFloat",
            "NormalNC",
            "SignColumn",
            "StatusLine",
            "StatusLineNC",
            "WinBar",
            "WinBarNC",
            "EndOfBuffer",
            "NeoTreeNormal",
            "NeoTreeNormalNC",
            "TelescopeNormal",
            "TelescopeBorder",
            "WhichKeyFloat",
          }
          for _, group in ipairs(groups) do
            vim.api.nvim_set_hl(0, group, { bg = bg, force = true })
          end
        end,
      })
    end,
  },
  {
    "AstroNvim/astroui",
    opts = {
      colorscheme = "oxocarbon",
    },
  },
  {
    "Julian/lean.nvim",
    event = { "BufReadPre *.lean", "BufNewFile *.lean" },
    dependencies = {
      "neovim/nvim-lspconfig",
      "nvim-lua/plenary.nvim",
    },
    opts = { mappings = true },
    keys = {
      { "<leader>iv", ":LeanInfoviewToggle<CR>", desc = "Toggle Lean Infoview" },
    },
  },
  {
    "mg979/vim-visual-multi",
    branch = "master",
    init = function()
      vim.g.VM_default_mappings = 1
      vim.g.VM_maps = {
        ["Find Under"] = "<C-d>",
        ["Find Subword Under"] = "<C-d>",
        ["Add Cursor Down"] = "<C-Down>",
        ["Add Cursor Up"] = "<C-Up>",
        ["Undo"] = "u",
        ["Redo"] = "<C-r>",
      }
    end,
  },
}
