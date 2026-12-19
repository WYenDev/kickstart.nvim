return {
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    priority = 1000,

    config = function()
      require('catppuccin').setup {
        flavour = 'mocha',

        color_overrides = {
          mocha = {
            -- Backgrounds (closer to Zed)
            base = '#24272c',
            mantle = '#21252b',
            crust = '#1b1e24',

            -- Surfaces
            surface0 = '#30343d',
            surface1 = '#3e4451',
            surface2 = '#4b5263',

            overlay0 = '#5c6370',
            overlay1 = '#7f848e',
            overlay2 = '#abb2bf',
            text = '#abb2bf',
            red = '#e06c75',
            maroon = '#e06c75',
            peach = '#d19a66',
            yellow = '#e5c07b',
            green = '#98c379',
            teal = '#e06c75',
            sky = '#56b6c2',
            sapphire = '#61afef',
            blue = '#61afef',
            mauve = '#c678dd',
            lavender = '#abb2bf',
          },
        },

        custom_highlights = function(colors)
          return {
            ------------------------------------------------------------------
            -- Editor UI
            ------------------------------------------------------------------
            Normal = { bg = colors.base },
            NormalNC = { bg = colors.base },
            SignColumn = { bg = colors.base },
            LineNr = { bg = colors.base },
            CursorLineNr = { fg = colors.lavender, bold = true },
            CursorLine = { bg = '#2c313a' },

            EndOfBuffer = { fg = colors.base },

            NormalFloat = { bg = colors.mantle },
            FloatBorder = {
              bg = colors.mantle,
              fg = colors.surface2,
            },

            Pmenu = { bg = colors.mantle },
            PmenuSel = {
              bg = colors.surface0,
              bold = true,
            },

            WinSeparator = {
              fg = colors.surface0,
            },

            Visual = {
              bg = colors.surface1,
            },

            Search = {
              bg = colors.yellow,
              fg = colors.base,
            },

            IncSearch = {
              bg = colors.peach,
              fg = colors.base,
            },

            ------------------------------------------------------------------
            -- Variables
            ------------------------------------------------------------------
            ['@variable'] = { fg = colors.text },
            ['@variable.builtin'] = { fg = colors.red },
            ['@variable.parameter'] = { fg = colors.maroon },
            ['@variable.member'] = { fg = colors.teal },

            ------------------------------------------------------------------
            -- Functions
            ------------------------------------------------------------------
            ['@function'] = { fg = colors.blue },
            ['@function.call'] = { fg = colors.blue },
            ['@function.method'] = { fg = colors.sapphire },
            ['@function.method.call'] = { fg = colors.sapphire },
            ['@function.builtin'] = { fg = colors.peach },

            ------------------------------------------------------------------
            -- Types
            ------------------------------------------------------------------
            ['@type'] = { fg = colors.sky },
            ['@type.builtin'] = { fg = colors.sky },
            ['@constructor'] = { fg = colors.lavender },

            ------------------------------------------------------------------
            -- Keywords
            ------------------------------------------------------------------
            ['@keyword'] = { fg = colors.mauve },
            ['@keyword.function'] = { fg = colors.mauve },
            ['@keyword.return'] = { fg = colors.mauve },
            ['@keyword.operator'] = { fg = colors.mauve },
            ['@conditional'] = { fg = colors.mauve },
            ['@repeat'] = { fg = colors.mauve },

            ------------------------------------------------------------------
            -- Constants
            ------------------------------------------------------------------
            ['@string'] = { fg = colors.green },
            ['@number'] = { fg = colors.peach },
            ['@boolean'] = { fg = colors.peach },
            ['@constant'] = { fg = colors.peach },

            ------------------------------------------------------------------
            -- Properties
            ------------------------------------------------------------------
            ['@property'] = { fg = colors.teal },
            ['@field'] = { fg = colors.teal },

            ------------------------------------------------------------------
            -- Operators
            ------------------------------------------------------------------
            ['@operator'] = { fg = colors.sky },
            ['@punctuation.bracket'] = { fg = colors.overlay2 },
            ['@punctuation.delimiter'] = { fg = colors.overlay2 },

            ------------------------------------------------------------------
            -- JSX / TSX
            ------------------------------------------------------------------
            ['@tag'] = { fg = colors.red },
            ['@tag.attribute'] = { fg = colors.yellow },
            ['@tag.delimiter'] = { fg = colors.overlay2 },

            ------------------------------------------------------------------
            -- Comments
            ------------------------------------------------------------------
            ['@comment'] = {
              fg = colors.overlay1,
              italic = false,
            },
          }
        end,
      }

      vim.cmd.colorscheme 'catppuccin'
    end,
  },
}
