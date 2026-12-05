return {
  'carlos-algms/agentic.nvim',
  dependencies = {
    { 'hakonharnes/img-clip.nvim', opts = {} },
  },
  --- @type agentic.PartialUserConfig
  opts = {
    provider = 'codex-acp',

    diff_preview = {
      enabled = true,
      layout = 'split',
      center_on_navigate_hunks = true,
    },

    acp_providers = {
      ['codex-acp'] = {
        command = '/opt/homebrew/bin/codex-acp',
      },
    },
  },

  config = function(_, opts)
    require('agentic').setup(opts)

    vim.api.nvim_create_autocmd('FileType', {
      pattern = 'agentic',
      callback = function()
        vim.keymap.set('i', '<Space>', '<Space>', {
          buffer = true,
          nowait = true,
          noremap = true,
        })
      end,
    })
  end,

  keys = {
    {
      '<leader>aa',
      function()
        require('agentic').toggle()
      end,
      mode = { 'n', 'v' },
      desc = 'Agentic: Toggle Chat Sidebar',
    },
    {
      '<leader>ac',
      function()
        require('agentic').add_selection_or_file_to_context()
      end,
      mode = { 'n', 'v' },
      desc = 'Agentic: Add File or Selection to Context',
    },
    {
      '<leader>an',
      function()
        require('agentic').new_session()
      end,
      mode = { 'n', 'v' },
      desc = 'Agentic: New Session',
    },
    {
      '<leader>ar',
      function()
        require('agentic').restore_session()
      end,
      mode = { 'n', 'v' },
      desc = 'Agentic: Restore Session',
      silent = true,
    },
    {
      '<leader>ad',
      function()
        require('agentic').add_current_line_diagnostics()
      end,
      mode = 'n',
      desc = 'Agentic: Add Current Line Diagnostic',
    },
    {
      '<leader>aD',
      function()
        require('agentic').add_buffer_diagnostics()
      end,
      mode = 'n',
      desc = 'Agentic: Add All Buffer Diagnostics',
    },
    {
      '<leader>as',
      function()
        require('agentic').stop_generation()
      end,
      mode = 'n',
      desc = 'Agentic: Stop Generation',
    },
    {
      '<leader>ap',
      '<cmd>PasteImage<CR>',
      mode = 'n',
      desc = 'Agentic: Paste image from clipboard',
    },
  },
}
