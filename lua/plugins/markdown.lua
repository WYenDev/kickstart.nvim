return {
  'MeanderingProgrammer/render-markdown.nvim',
  dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.icons' },
  ft = { 'markdown', 'AgenticChat' },
  opts = {
    anti_conceal = {
      enabled = true,
      ignore = {
        code_background = true,
      },
    },
    overrides = {
      filetype = {
        AgenticChat = {
          anti_conceal = { enabled = false },
          win_options = {
            concealcursor = { default = 'nvic', rendered = 'nvic' },
          },
        },
      },
    },
    pipe_table = {
      enabled = true,
      style = 'full',
      cell = 'padded',
    },
    win_options = {
      wrap = { default = true, rendered = true },
      linebreak = { default = true, rendered = true },
      breakindent = { default = true, rendered = true },
    },
  },
}
