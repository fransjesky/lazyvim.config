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
  {
    "D0nw0r/dark2026.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      local blue = "#569cd6"
      local teal = "#4ec9b0"
      local string_color = "#a5d6ff"
      local escape_color = "#d7ba7d"
      local operator_color = "#bfbfbf"
      local function_color = "#d2a8ff"
      local sidebar = "#191a1b"

      local function apply_overrides()
        -- Match the Snacks Explorer surfaces to VS Code's sidebar.
        for _, group in ipairs({
          "SnacksPickerNormal",
          "SnacksPickerBoxNormal",
          "SnacksPickerListNormal",
          "SnacksPickerInputNormal",
          "SnacksPickerPreviewNormal",
        }) do
          vim.api.nvim_set_hl(0, group, { fg = "#bfbfbf", bg = sidebar })
        end
        -- Snacks leaves the picker's main NormalFloat surface unmapped.
        vim.api.nvim_set_hl(0, "NormalFloat", { bg = sidebar })
        for _, group in ipairs({
          "SnacksPickerBorder",
          "SnacksPickerBoxBorder",
          "SnacksPickerListBorder",
          "SnacksPickerInputBorder",
          "SnacksPickerPreviewBorder",
        }) do
          vim.api.nvim_set_hl(0, group, { fg = "#2a2b2c", bg = sidebar })
        end
        vim.api.nvim_set_hl(0, "SnacksPickerTitle", { fg = "#bfbfbf", bg = sidebar, bold = true })
        vim.api.nvim_set_hl(0, "SnacksPickerFooter", { fg = "#8c8c8c", bg = sidebar })

        -- VS Code's bracket-pair colors, in nesting order.
        vim.api.nvim_set_hl(0, "RainbowDelimiterYellow", { fg = "#ffd700" })
        vim.api.nvim_set_hl(0, "RainbowDelimiterViolet", { fg = "#da70d6" })
        vim.api.nvim_set_hl(0, "RainbowDelimiterBlue", { fg = "#179fff" })

        -- Use teal for punctuation and literal values across filetypes.
        local teal_groups = {
          "Delimiter",
          "MatchParen",
          "Number",
          "Float",
          "Constant",
          "@punctuation.bracket",
          "@number",
          "@number.float",
          "@constant",
          "@constant.builtin",
          "@constant.macro",
          "@lsp.type.number",
          "@lsp.type.enumMember",
          "@lsp.type.const",
        }
        for _, group in ipairs(teal_groups) do
          vim.api.nvim_set_hl(0, group, { fg = teal })
        end

        -- Keep strings in VS Code Dark 2026's light-blue string color.
        for _, group in ipairs({ "String", "Character", "@string", "@string.escape", "@character", "@lsp.type.string" }) do
          vim.api.nvim_set_hl(0, group, { fg = string_color })
        end
        vim.api.nvim_set_hl(0, "@string.escape", { fg = escape_color })

        -- Booleans use VS Code's blue literal color, while other values stay teal.
        for _, group in ipairs({ "Boolean", "@boolean", "@lsp.type.boolean" }) do
          vim.api.nvim_set_hl(0, group, { fg = blue })
        end

        -- Some parsers use language-qualified capture groups.
        local languages = {
          "c",
          "cpp",
          "rust",
          "lua",
          "javascript",
          "typescript",
          "python",
          "go",
          "java",
          "php",
          "html",
          "css",
          "json",
          "yaml",
          "markdown",
        }
        for _, lang in ipairs(languages) do
          for _, capture in ipairs({
            "@punctuation.bracket",
            "@number",
            "@number.float",
            "@constant",
            "@constant.builtin",
          }) do
            vim.api.nvim_set_hl(0, capture .. "." .. lang, { fg = teal })
          end
          for _, capture in ipairs({ "@string", "@string.escape", "@character" }) do
            vim.api.nvim_set_hl(0, capture .. "." .. lang, { fg = string_color })
          end
          vim.api.nvim_set_hl(0, "@string.escape." .. lang, { fg = escape_color })
          vim.api.nvim_set_hl(0, "@boolean." .. lang, { fg = blue })
        end

        -- Match macros such as println! to ordinary function names.
        vim.api.nvim_set_hl(0, "@function.macro", { fg = function_color })
        vim.api.nvim_set_hl(0, "@lsp.type.macro", { fg = function_color })
        for _, lang in ipairs(languages) do
          vim.api.nvim_set_hl(0, "@function.macro." .. lang, { fg = function_color })
        end

        -- Keep keywords blue rather than using the theme's red keyword color.
        for _, group in ipairs({
          "Title",
          "Statement",
          "Conditional",
          "Repeat",
          "Label",
          "Keyword",
          "Exception",
          "PreProc",
          "Include",
          "Define",
          "Macro",
          "PreCondit",
          "StorageClass",
          "@keyword",
          "@keyword.coroutine",
          "@keyword.function",
          "@keyword.operator",
          "@keyword.import",
          "@keyword.type",
          "@keyword.modifier",
          "@keyword.repeat",
          "@keyword.return",
          "@keyword.debug",
          "@keyword.exception",
          "@keyword.conditional",
          "@keyword.conditional.ternary",
          "@keyword.directive",
          "@keyword.directive.define",
          "@type.builtin",
          "@type.qualifier",
          "@markup.heading",
          "@markup.italic",
          "@markup.list",
          "WhichKey",
          "@lsp.type.keyword",
          "@lsp.type.modifier",
          "@lsp.type.builtinType",
          "@lsp.typemod.keyword.async",
        }) do
          vim.api.nvim_set_hl(0, group, { fg = blue })
        end

        for _, group in ipairs({ "@variable.builtin", "@punctuation.special" }) do
          vim.api.nvim_set_hl(0, group, { fg = teal })
        end
        for _, lang in ipairs(languages) do
          for _, capture in ipairs({
            "@keyword",
            "@keyword.function",
            "@keyword.operator",
            "@keyword.import",
            "@keyword.type",
            "@keyword.modifier",
            "@keyword.repeat",
            "@keyword.return",
            "@keyword.debug",
            "@keyword.exception",
            "@keyword.conditional",
            "@keyword.directive",
            "@type.builtin",
            "@type.qualifier",
            "@markup.heading",
            "@markup.italic",
            "@markup.list",
          }) do
            vim.api.nvim_set_hl(0, capture .. "." .. lang, { fg = blue })
          end
          for _, capture in ipairs({ "@variable.builtin", "@punctuation.special" }) do
            vim.api.nvim_set_hl(0, capture .. "." .. lang, { fg = teal })
          end
        end

        -- Match VS Code's neutral foreground for punctuation operators such as `=`.
        for _, group in ipairs({ "Operator", "@operator", "@lsp.type.operator" }) do
          vim.api.nvim_set_hl(0, group, { fg = operator_color })
        end
        for _, lang in ipairs(languages) do
          vim.api.nvim_set_hl(0, "@operator." .. lang, { fg = operator_color })
        end
      end

      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "dark2026",
        callback = apply_overrides,
      })
      vim.cmd.colorscheme("dark2026")
    end,
  },
  {
    "HiPhish/rainbow-delimiters.nvim",
    event = { "BufReadPost", "BufNewFile" },
    init = function()
      vim.g.rainbow_delimiters = {
        highlight = {
          "RainbowDelimiterYellow",
          "RainbowDelimiterViolet",
          "RainbowDelimiterBlue",
        },
      }
    end,
  },
  -- Configure LazyVim to load the colorscheme
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "dark2026",
    },
  },
}
