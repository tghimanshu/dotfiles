return {
  'nvim-lualine/lualine.nvim',
  config = function()
    local mode = {
      'mode',
      fmt = function(str)
        return ' ' .. str:sub(1, 1)
      end,
    }

    local filename = {
      'filename',
      file_status = true, -- displays file status (readonly status, modified status)
      path = 0, -- 0 = just filename, 1 = relative path, 2 = absolute path
    }

    local hide_in_width = function()
      return vim.fn.winwidth(0) > 100
    end

    local branch = {
      'branch',
      cond = hide_in_width,
    }

    local diagnostics = {
      'diagnostics',
      sources = { 'nvim_diagnostic' },
      sections = { 'error', 'warn' },
      symbols = { error = ' ', warn = ' ', info = ' ', hint = ' ' },
      colored = false,
      update_in_insert = false,
      always_visible = false,
      cond = hide_in_width,
    }

    local diff = {
      'diff',
      colored = false,
      symbols = { added = ' ', modified = ' ', removed = ' ' }, -- changes diff symbols
      cond = hide_in_width,
    }

    -- "recording @q" — showmode is off, so without this macros record invisibly
    local recording = {
      function()
        return '\u{f044a} recording @' .. vim.fn.reg_recording()
      end,
      cond = function()
        return vim.fn.reg_recording() ~= ''
      end,
      color = { fg = '#ff5189', gui = 'bold' },
    }

    -- [3/12] while searching
    local searchcount = { 'searchcount', maxcount = 999, timeout = 120 }

    -- Active language servers for this buffer (Copilot shown separately)
    local function lsp_names()
      local names = {}
      for _, c in ipairs(vim.lsp.get_clients { bufnr = 0 }) do
        if c.name ~= 'copilot' then
          table.insert(names, c.name)
        end
      end
      return names
    end
    local lsp = {
      function()
        return '\u{f085} ' .. table.concat(lsp_names(), ' ')
      end,
      cond = function()
        return hide_in_width() and #lsp_names() > 0
      end,
      color = { fg = '#80a0ff' },
    }

    -- Copilot: green = attached to this buffer, grey = loaded but not attached
    local copilot = {
      function()
        return '\u{ec1e}'
      end,
      cond = function()
        return package.loaded['copilot'] ~= nil
      end,
      color = function()
        local attached = #vim.lsp.get_clients { bufnr = 0, name = 'copilot' } > 0
        return { fg = attached and '#8cc85f' or '#626262' }
      end,
    }

    require('lualine').setup {
      options = {
        icons_enabled = true,
        theme = 'moonfly', -- Match active colorscheme
        section_separators = { left = '', right = '' },
        component_separators = { left = '│', right = '│' },
        disabled_filetypes = { 'snacks_dashboard', 'neo-tree' },
        always_divide_middle = false,
        globalstatus = true,
      },
      sections = {
        lualine_a = { mode },
        lualine_b = { branch },
        lualine_c = { filename },
        lualine_x = { recording, searchcount, diagnostics, diff, lsp, copilot },
        lualine_y = { 'location' },
        lualine_z = {},
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = { { 'filename', path = 1 } },
        lualine_x = { { 'location', padding = 0 } },
        lualine_y = {},
        lualine_z = {},
      },
      tabline = {},
      extensions = { 'fugitive' },
    }

    -- Redraw immediately when a macro starts/stops recording
    local refresh = function()
      require('lualine').refresh { place = { 'statusline' } }
    end
    local group = vim.api.nvim_create_augroup('lualine-recording', { clear = true })
    vim.api.nvim_create_autocmd('RecordingEnter', { group = group, callback = refresh })
    vim.api.nvim_create_autocmd('RecordingLeave', {
      group = group,
      callback = function()
        -- reg_recording() is still set during RecordingLeave; refresh just after
        vim.defer_fn(refresh, 50)
      end,
    })
  end,
}
