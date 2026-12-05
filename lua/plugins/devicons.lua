return {
  {
    'nvim-tree/nvim-web-devicons',
    config = function()
      require('nvim-web-devicons').set_icon {
        proto = {
          icon = '',
          color = '#7d83c1',
          name = 'Proto',
        },
      }
    end,
  },
}
