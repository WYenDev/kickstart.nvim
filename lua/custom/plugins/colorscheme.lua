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
            base = '#1e1f22',
            mantle = '#181a1f',
            crust = '#141519',

            -- Surfaces
            surface0 = '#2a2d33',
            surface1 = '#333842',
            surface2 = '#3d434d',

            overlay0 = '#565b66',
            overlay1 = '#6b7280',
            overlay2 = '#808892',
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
            CursorLine = { bg = '#25272c' },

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
            ['@type'] = { fg = colors.yellow },
            ['@type.builtin'] = { fg = colors.yellow },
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
              italic = true,
            },
          }
        end,
      }

      vim.cmd.colorscheme 'catppuccin'
    end,
  },
}
