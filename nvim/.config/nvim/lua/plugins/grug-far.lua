-- grug-far.lua — project-wide search & replace in one buffer (uses ripgrep)
-- <leader>sR opens it; on a selection or word, it pre-fills the search
return {
  'MagicDuck/grug-far.nvim',
  cmd = 'GrugFar',
  opts = {},
  keys = {
    {
      '<leader>sR',
      function()
        require('grug-far').open { prefills = { search = vim.fn.expand '<cword>' } }
      end,
      desc = '[S]earch & [R]eplace in project (word under cursor)',
    },
    {
      '<leader>sR',
      function()
        require('grug-far').with_visual_selection()
      end,
      mode = 'v',
      desc = '[S]earch & [R]eplace in project (selection)',
    },
  },
}
