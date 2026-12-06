-- misc.lua — Small quality-of-life plugins
return {

  -- ── Scroll past EOF (single entry, was duplicated) ──────────────────
  {
    'Aasim-A/scrollEOF.nvim',
    event = { 'CursorMoved', 'WinScrolled' },
    opts = {},
  },

  -- ── Diagnostics panel ────────────────────────────────────────────────
  {
    'folke/trouble.nvim',
    opts = {},
    cmd = 'Trouble',
    keys = {
      -- Under <leader>t (toggle) because <leader>x alone closes the buffer
      { '<leader>tt', '<cmd>Trouble diagnostics toggle<cr>', desc = 'Diagnostics (Trouble)' },
      { '<leader>tT', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', desc = 'Buffer Diagnostics (Trouble)' },
      { '<leader>cs', '<cmd>Trouble symbols toggle focus=false<cr>', desc = 'Symbols (Trouble)' },
      { '<leader>cl', '<cmd>Trouble lsp toggle focus=false win.position=right<cr>', desc = 'LSP Refs/Defs (Trouble)' },
      { '<leader>tL', '<cmd>Trouble loclist toggle<cr>', desc = 'Location List (Trouble)' },
      { '<leader>tQ', '<cmd>Trouble qflist toggle<cr>', desc = 'Quickfix List (Trouble)' },
    },
  },

  -- ── Tmux / split navigation ──────────────────────────────────────────
  { 'christoomey/vim-tmux-navigator' },

  -- ── Auto-detect indentation ──────────────────────────────────────────
  { 'NMAC427/guess-indent.nvim' },

  -- ── Git: fugitive + GitHub browser ──────────────────────────────────
  {
    'tpope/vim-fugitive',
    config = function()
      vim.keymap.set('n', '<leader>ga', function()
        vim.cmd.Git 'add .'
      end, { desc = 'Git Add all' })
      vim.keymap.set('n', '<leader>gc', function()
        vim.cmd.Git 'commit'
      end, { desc = 'Git Commit' })
      vim.keymap.set('n', '<leader>gP', function()
        vim.cmd.Git 'push'
      end, { desc = 'Git Push' })
      vim.keymap.set('n', '<leader>gp', function()
        vim.cmd.Git { 'pull', '--rebase' }
      end, { desc = 'Git Pull (rebase)' })
      vim.keymap.set('n', '<leader>gs', function()
        vim.cmd.Git()
      end, { desc = 'Git Status' })
      vim.keymap.set('n', '<leader>gd', function()
        vim.cmd.Gdiffsplit()
      end, { desc = 'Git Diff split' })
      vim.keymap.set('n', '<leader>gb', function()
        vim.cmd.Git 'blame'
      end, { desc = 'Git Blame' })
    end,
  },
  { 'tpope/vim-rhubarb' }, -- GBrowse → open in GitHub

  -- ── Which-key — keymap cheatsheet ────────────────────────────────────
  {
    'folke/which-key.nvim',
    event = 'VimEnter',
    opts = {
      delay = 0,
      icons = {
        mappings = vim.g.have_nerd_font,
        keys = vim.g.have_nerd_font and {} or {
          Up = '<Up> ',
          Down = '<Down> ',
          Left = '<Left> ',
          Right = '<Right> ',
          C = '<C-…> ',
          M = '<M-…> ',
          D = '<D-…> ',
          S = '<S-…> ',
          CR = '<CR> ',
          Esc = '<Esc> ',
          Space = '<Space> ',
          Tab = '<Tab> ',
        },
      },
      spec = {
        { '<leader>c', group = '[C]ode / Symbols' },
        { '<leader>d', group = '[D]iagnostics / Debug' },
        { '<leader>g', group = '[G]it' },
        { '<leader>n', group = '[N]otes / Vault' },
        { '<leader>s', group = '[S]earch' },
        { '<leader>t', group = '[T]oggle / Tabs / Trouble' },
        { '<leader>w', group = '[W]rite / [W]indow / [W]orkspace' },
      },
    },
  },

  -- ── Autopairs ────────────────────────────────────────────────────────
  {
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    config = true,
  },
  -- Auto close/rename HTML/JSX tags (needs setup to do anything)
  {
    'windwp/nvim-ts-autotag',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {},
  },

  -- ── Code outline ─────────────────────────────────────────────────────
  {
    'stevearc/aerial.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
    cmd = { 'AerialToggle', 'AerialNavToggle' },
    keys = {
      { '<leader>co', '<cmd>AerialToggle!<CR>', desc = '[C]ode [O]utline (Aerial)' },
    },
    opts = {},
  },

  -- ── Hardtime — break bad motion habits (hint mode: suggests, never blocks) ──
  {
    'm4xshen/hardtime.nvim',
    event = 'VeryLazy',
    dependencies = { 'MunifTanjim/nui.nvim' },
    keys = {
      { '<leader>tH', '<cmd>Hardtime toggle<cr>', desc = '[T]oggle [H]ardtime' },
    },
    opts = {
      restriction_mode = 'hint', -- show a hint after repeated jjjj instead of blocking
      max_count = 4, -- allow up to 4 repeats of h/j/k/l/+/- before hinting
      disable_mouse = false, -- you use the mouse (mouse = 'a')
      -- arrow keys resize splits in this config — don't disable them
      disabled_keys = {
        ['<Up>'] = false,
        ['<Down>'] = false,
        ['<Left>'] = false,
        ['<Right>'] = false,
      },
      disabled_filetypes = {
        'snacks_dashboard',
        'neo-tree',
        'yazi',
        'TelescopePrompt',
        'trouble',
        'harpoon',
        'undotree',
        'leetcode.nvim',
        'markdown', -- prose: j/k moves by screen line here
      },
    },
  },

  -- ── Sticky context: current function/class pinned at the top ────────
  {
    'nvim-treesitter/nvim-treesitter-context',
    event = { 'BufReadPost', 'BufNewFile' },
    opts = {
      max_lines = 3, -- never take more than 3 lines
      multiline_threshold = 1, -- show only the first line of multi-line signatures
      trim_scope = 'outer',
    },
    keys = {
      {
        '[x',
        function()
          require('treesitter-context').go_to_context(vim.v.count1)
        end,
        desc = 'Jump to conte(x)t (enclosing function/class)',
      },
      { '<leader>tc', '<cmd>TSContext toggle<cr>', desc = '[T]oggle sticky [C]ontext' },
    },
  },

  -- ── Todo comments ────────────────────────────────────────────────────
  {
    'folke/todo-comments.nvim',
    event = 'VimEnter',
    dependencies = { 'nvim-lua/plenary.nvim' },
    opts = { signs = false },
  },

  -- ── Color highlighter  (#hex, rgb() etc.) ────────────────────────────
  {
    -- maintained fork of norcalli/nvim-colorizer.lua (the original used deprecated
    -- vim.tbl_flatten and printed a warning)
    'catgoose/nvim-colorizer.lua',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {},
  },

  -- ── mini.nvim: text objects + surround ───────────────────────────────
  {
    'echasnovski/mini.nvim',
    config = function()
      require('mini.ai').setup { n_lines = 500 } -- va), yinq, ci'
      require('mini.surround').setup() -- saiw), sd', sr)'
    end,
  },

  -- ── LeetCode inside Neovim ───────────────────────────────────────────
  {
    'kawre/leetcode.nvim',
    cmd = 'Leet',
    build = ':TSUpdate',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'MunifTanjim/nui.nvim',
    },
    opts = {
      lang = 'python3',
    },
  },

  -- ── Flash.nvim — lightning fast navigation (s / S) ───────────────────
  -- Uses <leader>j instead of 's' to avoid conflict with mini.surround
  {
    'folke/flash.nvim',
    event = 'VeryLazy',
    ---@type Flash.Config
    opts = {
      modes = {
        -- Disable flash in regular / search so n/N still work normally
        search = { enabled = false },
        char = { enabled = false },
      },
    },
    keys = {
      {
        '<leader>j',
        mode = { 'n', 'x', 'o' },
        function()
          require('flash').jump()
        end,
        desc = 'Flash Jump',
      },
      {
        '<leader>J',
        mode = { 'n', 'x', 'o' },
        function()
          require('flash').treesitter()
        end,
        desc = 'Flash Treesitter',
      },
    },
  },

  -- ── Yazi — floating file manager (neo-tree is the sidebar on <leader>e) ─
  -- Miller-columns file manager with live previews (incl. images).
  -- Requires `yazi` installed on your system (brew install yazi / yay -S yazi)
  {
    'mikavilpas/yazi.nvim',
    event = 'VeryLazy', -- needed so `nvim <dir>` opens yazi
    dependencies = { 'folke/snacks.nvim', 'nvim-lua/plenary.nvim' },
    keys = {
      { '<leader>E', mode = { 'n', 'v' }, '<cmd>Yazi<cr>', desc = 'Yazi at current file' },
      { '<leader>Y', '<cmd>Yazi cwd<cr>', desc = 'Yazi at working dir' },
    },
    ---@type YaziConfig
    opts = {
      -- `nvim .` / `:e some/dir` opens yazi (netrw is disabled in options.lua)
      open_for_directories = true,
      floating_window_scaling_factor = 0.85,
      yazi_floating_window_border = 'rounded',
      keymaps = {
        show_help = '<f1>',
        open_file_in_vertical_split = '<c-v>',
        open_file_in_horizontal_split = '<c-s>',
        open_file_in_tab = '<c-t>',
        grep_in_directory = '<c-g>',
        replace_in_directory = '<c-r>',
        cycle_open_buffers = '<tab>',
        copy_relative_path_to_clipboard = '<c-y>',
        change_working_directory = '<c-\\>',
        open_url_in_browser = 'gu',
      },
    },
  },
  {
    'nvim-flutter/flutter-tools.nvim',
    ft = 'dart',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'stevearc/dressing.nvim', -- optional for vim.ui.select
    },
    config = true,
  },
  {
    'mbbill/undotree',
    cmd = 'UndotreeToggle',
    keys = { { '<leader>u', '<cmd>UndotreeToggle<CR>', desc = '[U]ndo tree' } },
  },
  {
    'mattkubej/jest.nvim',
    cmd = { 'Jest', 'JestFile', 'JestSingle', 'JestCoverage' },
  },
  {
    'Equilibris/nx.nvim',

    dependencies = {
      'nvim-telescope/telescope.nvim',
    },

    opts = {
      -- See below for config options
      nx_cmd_root = 'npx nx',
    },

    -- Plugin will load when you use these keys
    keys = {
      { '<leader>nx', '<cmd>Telescope nx actions<CR>', desc = 'nx actions' },
    },
  },
}
