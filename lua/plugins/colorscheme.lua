return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = {
      flavour = "mocha",
      float = {
        transparent = false,
        solid = false,
      },
      transparent_background = false,
      color_overrides = {
        mocha = {
          pink = "#cba6f7",
        },
      },
    },
  },
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "moon",
      on_colors = function(colors)
        colors.purple = "#cba6f7"
      end,
    },
  },
  -- Configure LazyVim to load the colorscheme
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "tokyonight",
    },
  },
}
