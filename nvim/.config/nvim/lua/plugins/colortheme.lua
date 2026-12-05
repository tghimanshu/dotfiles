return {
  -- NOTE: Active
  {
    'bluz71/vim-moonfly-colors',
    name = 'moonfly',
    lazy = false,
    priority = 1000,
    init = function()
      vim.g.moonflyVirtualTextColor = true
      vim.g.moonflyTransparent = true -- start transparent
    end,
    config = function()
      -- Toggle background transparency (note: moonfly's option is `moonflyTransparent`, capital T)
      vim.keymap.set('n', '<leader>tb', function()
        vim.g.moonflyTransparent = not vim.g.moonflyTransparent
        vim.cmd.colorscheme 'moonfly'
      end, { noremap = true, silent = true, desc = '[T]oggle [B]ackground transparency' })

      vim.cmd.colorscheme 'moonfly'
    end,
  },
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    lazy = true, -- not active; lazy.nvim still loads it on `:colorscheme catppuccin`
    -- config = function()
    --   vim.cmd.colorscheme = 'catppuccin'
    -- end,
  },
  -- Extra Color Schemes Tried
  -- {
  --     'folke/tokyonight.nvim',
  --     priority = 1000, -- Make sure to load this before all the other start plugins.
  --     config = function()
  --         ---@diagnostic disable-next-line: missing-fields
  --         require('tokyonight').setup {
  --             styles = {
  --                 comments = { italic = false }, -- Disable italics in comments
  --             },
  --         }
  --
  --         -- Load the colorscheme here.
  --         -- Like many other themes, this one has different styles, and you could load
  --         -- any other, such as 'tokyonight-storm', 'tokyonight-moon', or 'tokyonight-day'.
  --     end,
  -- },
  -- {
  --     "navarasu/onedark.nvim",
  --     priority = 1000, -- make sure to load this before all the other start plugins
  --     config = function()
  --         require('onedark').setup {
  --             style = 'warmer'
  --         }
  --         require('onedark').load()
  --     end
  -- },
}
