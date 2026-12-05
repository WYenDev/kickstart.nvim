return {
  'sindrets/diffview.nvim',
  dependencies = {
    'nvim-lua/plenary.nvim',
  },
  keys = {
    { '<leader>gV', '<cmd>DiffviewOpen<cr>', desc = 'Git Diffview Open' },
    { '<leader>gC', '<cmd>DiffviewClose<cr>', desc = 'Git Diffview Close' },
    { '<leader>gH', '<cmd>DiffviewFileHistory<cr>', desc = 'Git Diffview File History' },
  },
}
