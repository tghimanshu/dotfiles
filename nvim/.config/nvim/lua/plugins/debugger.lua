-- debugger.lua — nvim-dap + UI + Mason-managed adapters
-- Lazy-loaded on the debug keys: mason-nvim-dap's adapter configs cost ~450ms
-- (exepath lookups) if loaded at startup.
return {
  {
    'mfussenegger/nvim-dap',
    dependencies = {
      'rcarriga/nvim-dap-ui',
      'nvim-neotest/nvim-nio',
      {
        'jay-babu/mason-nvim-dap.nvim',
        dependencies = { 'mason-org/mason.nvim' },
        opts = {
          -- Debug adapters to install via Mason
          ensure_installed = { 'python', 'codelldb', 'delve' }, -- debugpy, C/C++/Rust, Go
          automatic_installation = true,
          -- handlers = {} (NOT nil) is what makes mason-nvim-dap auto-configure every
          -- installed adapter with its default config. nil = configure nothing.
          handlers = {},
        },
      },
    },
    cmd = { 'DapContinue', 'DapToggleBreakpoint', 'DapNew' },
    keys = {
      { '<leader>db', '<cmd>DapToggleBreakpoint<CR>', desc = 'Debug: Toggle Breakpoint' },
      { '<leader>dr', '<cmd>DapContinue<CR>', desc = 'Debug: Run / Continue' },
      {
        '<leader>di',
        function()
          require('dap').step_into()
        end,
        desc = 'Debug: Step Into',
      },
      {
        '<leader>do',
        function()
          require('dap').step_over()
        end,
        desc = 'Debug: Step Over',
      },
      {
        '<leader>dO',
        function()
          require('dap').step_out()
        end,
        desc = 'Debug: Step Out',
      },
      {
        '<leader>du',
        function()
          require('dapui').toggle()
        end,
        desc = 'Debug: Toggle UI',
      },
    },
    config = function()
      local dap, dapui = require 'dap', require 'dapui'
      dapui.setup()
      dap.listeners.after.event_initialized['dapui_config'] = dapui.open
      dap.listeners.before.event_terminated['dapui_config'] = dapui.close
      dap.listeners.before.event_exited['dapui_config'] = dapui.close
    end,
  },
}
