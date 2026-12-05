-- Adds git related signs to the gutter, as well as utilities for managing changes
local signs = {
  add = { text = '+' },
  change = { text = '~' },
  delete = { text = '_' },
  topdelete = { text = '‾' },
  changedelete = { text = '~' },
}

return {
  'lewis6991/gitsigns.nvim',
  event = { 'BufReadPre', 'BufNewFile' },
  opts = {
    signs = signs,
    signs_staged = signs,
    on_attach = function(bufnr)
      local gs = require 'gitsigns'
      local map = function(mode, keys, fn, desc)
        vim.keymap.set(mode, keys, fn, { buffer = bufnr, desc = desc })
      end

      map('n', ']h', function()
        gs.nav_hunk 'next'
      end, 'Next git hunk')
      map('n', '[h', function()
        gs.nav_hunk 'prev'
      end, 'Previous git hunk')
      map('n', '<leader>gh', gs.preview_hunk, 'Git: preview [h]unk')
      map('n', '<leader>gS', gs.stage_hunk, 'Git: [S]tage hunk')
      map('n', '<leader>gr', gs.reset_hunk, 'Git: [r]eset hunk')
      map('v', '<leader>gS', function()
        gs.stage_hunk { vim.fn.line '.', vim.fn.line 'v' }
      end, 'Git: [S]tage selected lines')
      map('v', '<leader>gr', function()
        gs.reset_hunk { vim.fn.line '.', vim.fn.line 'v' }
      end, 'Git: [r]eset selected lines')
    end,
  },
}
