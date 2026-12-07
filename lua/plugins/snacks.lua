return {
  {
    "folke/snacks.nvim",
    ---@type snacks.Config
    opts = {
      image = {
        -- your image configuration comes here
        -- or leave it empty to use the default settings
        -- refer to the configuration section below
      },
      ---@type table<string, snacks.win.Config>
      styles = {
        -- your styles configuration comes here
        -- or leave it empty to use the default settings
        -- refer to the configuration section below
      },
      picker = {
        sources = {
          explorer = {
            layout = {
              layout = {
                position = "left", -- "left", "right", "top", "bottom"
              },
            },
          },
        },
      },
    },
  },
}
