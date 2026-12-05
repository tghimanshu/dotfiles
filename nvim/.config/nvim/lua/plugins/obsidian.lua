local vault = '~/personal/notes'

local function slugify(title)
  return (title:gsub('%s+', '-'):gsub('[^A-Za-z0-9-]', ''):lower())
end

--- Keymap callback: prompt for a title, open <vault>/<folder>/<slug>.md and,
--- if the note is new, insert the given Obsidian template.
local function new_note(folder, template, label)
  return function()
    vim.ui.input({ prompt = label .. ' title: ' }, function(title)
      if not title or title == '' then
        return
      end
      local path = vim.fn.expand(vault .. '/' .. folder .. '/') .. slugify(title) .. '.md'
      local exists = vim.fn.filereadable(path) == 1
      vim.cmd.edit(vim.fn.fnameescape(path))
      if not exists then
        vim.cmd('Obsidian template ' .. template)
      end
    end)
  end
end

return {
  {
    'obsidian-nvim/obsidian.nvim',
    version = '*',
    -- ft = 'markdown',
    cmd = {
      'Obsidian',
    },
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-telescope/telescope.nvim',
      'nvim-treesitter/nvim-treesitter',
    },
    ---@module 'obsidian'
    ---@type obsidian.config
    opts = {
      legacy_commands = false,
      workspaces = {
        {
          name = 'main',
          path = '~/personal/notes',
        },
      },
      notes_subdir = '00-Inbox',
      new_notes_location = 'notes_subdir',

      daily_notes = {
        folder = '10-daily',
        date_format = '%Y-%m-%d',
        template = 'daily',
      },

      templates = {
        folder = '90-templates',
        date_format = '%Y-%m-%d',
        time_format = '%H:%M',
      },

      completion = {
        min_chars = 2,
      },

      picker = {
        name = 'telescope.nvim',
      },

      checkbox = {
        enabled = true,
        create_new = true,
        order = { ' ', '/', 'x', '-' },
      },

      note_id_func = function(title)
        local ts = tostring(os.time())
        if title and title ~= '' then
          return ts .. '-' .. slugify(title)
        end
        return ts
      end,

      ui = {
        enable = false,
        -- conceal = true,
        -- warn_on_conceal_not_set = false,
      },
    },

    keys = {
      {
        '<leader>nh',
        function()
          vim.cmd('edit ' .. vim.fn.expand '~/personal/notes/Home.md')
        end,
        desc = 'Notes: Home',
      },
      {
        '<leader>nI',
        function()
          vim.cmd('edit ' .. vim.fn.expand '~/personal/notes/00-Inbox/00-Inbox.md')
        end,
        desc = 'Notes: Inbox',
      },
      {
        '<leader>n.',
        function()
          vim.cmd('edit ' .. vim.fn.expand '~/personal/notes/tasks.md')
        end,
        desc = 'Notes: Tasks',
      },
      { '<leader>nd', '<cmd>Obsidian today<CR>', desc = "Notes: Today's note" },
      { '<leader>nk', '<cmd>Obsidian tomorrow<CR>', desc = "Notes: Tomorrow's note" },
      { '<leader>ny', '<cmd>Obsidian yesterday<CR>', desc = "Notes: Yesterday's note" },
      { '<leader>nn', '<cmd>Obsidian new<CR>', desc = 'Notes: New note' },
      { '<leader>no', '<cmd>Obsidian quick_switch<CR>', desc = 'Notes: Quick switch' },
      { '<leader>nf', '<cmd>Obsidian search<CR>', desc = 'Notes: Search' },
      -- { '<leader>nb', '<cmd>Obsidian backlinks<CR>', desc = 'Notes: Backlinks' },
      { '<leader>nt', '<cmd>Obsidian tags<CR>', desc = 'Notes: Tags' },
      { '<leader>ni', '<cmd>Obsidian template<CR>', desc = 'Notes: Insert template' },
      { '<leader><CR>', '<cmd>Obsidian toggle_checkbox<CR>', desc = 'Notes: Toggle checkbox' },
      {
        '<leader>np',
        function()
          require('telescope.builtin').find_files { cwd = vim.fn.expand '~/personal/notes/01-projects' }
        end,
        desc = 'Notes: Projects',
      },
      {
        '<leader>na',
        function()
          require('telescope.builtin').find_files { cwd = vim.fn.expand '~/personal/notes/02-areas' }
        end,
        desc = 'Notes: Areas',
      },
      {
        '<leader>nr',
        function()
          require('telescope.builtin').find_files { cwd = vim.fn.expand '~/personal/notes/03-resources' }
        end,
        desc = 'Notes: Resources',
      },
      { '<leader>nP', new_note('01-projects', 'project', 'Project'), desc = 'Notes: New project' },
      { '<leader>nA', new_note('02-areas', 'area', 'Area'), desc = 'Notes: New area' },
      { '<leader>nR', new_note('03-resources', 'resource', 'Resource'), desc = 'Notes: New resource' },
    },
  },
}
