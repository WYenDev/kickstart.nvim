return {
  'esmuellert/codediff.nvim',
  cmd = 'CodeDiff',
  opts = {
    keymaps = {
      view = { quit = '<leader>gC' },
    },
  },
  keys = {
    { '<leader>gV', '<cmd>CodeDiff<cr>', desc = 'Git Diff Open' },
    { '<leader>gH', '<cmd>CodeDiff history<cr>', desc = 'Git Diff History' },
  },
}
