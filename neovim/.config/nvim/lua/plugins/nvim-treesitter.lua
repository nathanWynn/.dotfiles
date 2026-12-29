return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      local treesitter = require 'nvim-treesitter'
      treesitter.setup { install_dir = vim.fn.stdpath 'data' .. '/site' }
      vim.treesitter.language.register('bash', 'sh')
      vim.treesitter.language.register('embedded_template', 'eruby')

      local function start(bufnr)
        if vim.api.nvim_buf_is_loaded(bufnr) and vim.treesitter.get_parser(bufnr) then
          vim.treesitter.start(bufnr)
        end
      end

      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('treesitter-highlight', { clear = true }),
        callback = function(event)
          start(event.buf)
        end,
      })

      treesitter
        .install({
          'ruby',
          'go',
          'rust',
          'lua',
          'vim',
          'vimdoc',
          'query',
          'markdown',
          'markdown_inline',
          'bash',
          'json',
          'yaml',
          'toml',
          'embedded_template',
          'html',
        })
        :await(vim.schedule_wrap(function(err, success)
          if err or success == false then
            vim.notify('Treesitter parser installation failed; see :TSLog', vim.log.levels.ERROR)
            return
          end
          for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
            start(bufnr)
          end
        end))
    end,
  },
}
