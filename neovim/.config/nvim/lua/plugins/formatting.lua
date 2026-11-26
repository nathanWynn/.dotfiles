return {
  'stevearc/conform.nvim',
  event = 'BufWritePre',
  cmd = 'ConformInfo',
  keys = {
    {
      '<leader>f',
      function()
        require('conform').format { async = true, lsp_format = 'fallback' }
      end,
      mode = { 'n', 'x' },
      desc = 'Format buffer or selection',
    },
  },
  opts = {
    format_on_save = function(bufnr)
      if vim.bo[bufnr].filetype == 'c' or vim.bo[bufnr].filetype == 'cpp' then
        return
      end
      return { timeout_ms = 1000, lsp_format = 'fallback' }
    end,
    formatters_by_ft = {
      lua = { 'stylua' },
      go = { 'goimports', 'gofumpt' },
      -- Ruby and Rust use the LSP fallback.
    },
  },
}
