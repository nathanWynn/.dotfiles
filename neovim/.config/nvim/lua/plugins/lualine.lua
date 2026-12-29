return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'echasnovski/mini.nvim' },
  opts = function()
    local palette = vim.fn['everforest#get_palette'](vim.g.everforest_background or 'medium', vim.g.everforest_colors_override or vim.empty_dict())
    local theme = {}
    for mode, accent in pairs {
      normal = 'green',
      insert = 'blue',
      visual = 'purple',
      replace = 'red',
      command = 'yellow',
      terminal = 'aqua',
      inactive = 'grey1',
    } do
      local transparent = { fg = palette.fg[1], bg = 'NONE' }
      theme[mode] = {
        a = { fg = palette.bg0[1], bg = palette[accent][1], gui = 'bold' },
        b = transparent,
        c = transparent,
        x = transparent,
        y = transparent,
        z = transparent,
      }
    end

    require('mini.icons').mock_nvim_web_devicons()

    local function separator()
      return {
        function()
          return '│'
        end,
        color = { fg = palette.bg3[1] },
        padding = 0,
      }
    end

    return {
      options = {
        theme = theme,
        component_separators = '',
        section_separators = '',
        globalstatus = true,
        disabled_filetypes = { statusline = { 'snacks_dashboard' } },
      },
      sections = {
        lualine_a = {
          {
            'mode',
            fmt = function(mode)
              return mode:sub(1, 1)
            end,
          },
        },
        lualine_b = {
          { 'branch', color = { fg = palette.green[1] } },
          {
            'diff',
            source = function()
              local signs = vim.b.gitsigns_status_dict
              if signs then
                return { added = signs.added, modified = signs.changed, removed = signs.removed }
              end
            end,
            padding = { left = 0, right = 1 },
          },
          separator(),
        },
        lualine_c = {
          { 'filename', path = 4, shorting_target = 20, color = { fg = palette.blue[1] } },
          { 'diagnostics', sources = { 'nvim_diagnostic' }, padding = { left = 0, right = 1 } },
        },
        lualine_x = {
          {
            function()
              local buffers = vim.fn.getbufinfo { buflisted = 1 }
              for index, buffer in ipairs(buffers) do
                if buffer.bufnr == vim.api.nvim_get_current_buf() then
                  return string.format(' %d/%d', index, #buffers)
                end
              end
              return ''
            end,
            color = { fg = palette.yellow[1] },
          },
        },
        lualine_y = {
          separator(),
          { 'filetype', icon_only = true, colored = false, color = { fg = palette.blue[1] } },
        },
        lualine_z = {
          separator(),
          { 'location', color = { fg = palette.red[1] } },
        },
      },
    }
  end,
}
