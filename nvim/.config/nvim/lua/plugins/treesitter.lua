-- treesitter.lua — nvim-treesitter (`main` branch rewrite)
--
-- The `main` branch no longer has a module system: `ensure_installed`,
-- `highlight = { enable = true }`, `auto_install` etc. are silently ignored.
-- Instead we:
--   1. install parsers explicitly with require('nvim-treesitter').install()
--   2. start highlighting ourselves with vim.treesitter.start() on FileType
--
-- Requires the `tree-sitter` CLI (brew install tree-sitter-cli) to build parsers.
local parsers = {
  'bash',
  'c',
  'cmake',
  'cpp',
  'css',
  'dart',
  'dockerfile',
  'gitignore',
  'go',
  'html',
  'javascript',
  'json',
  'lua',
  'make',
  'markdown',
  'markdown_inline',
  'python',
  'regex',
  'rust',
  'sql',
  'terraform',
  'toml',
  'tsx',
  'typescript',
  'vim',
  'vimdoc',
  'yaml',
}

return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false, -- the main branch does not support lazy-loading
    build = ':TSUpdate',
    config = function()
      local ts = require 'nvim-treesitter'
      ts.install(parsers)

      vim.api.nvim_create_autocmd('FileType', {
        desc = 'Start treesitter highlighting + indent (auto-installing missing parsers)',
        group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
        callback = function(args)
          local lang = vim.treesitter.language.get_lang(args.match)
          if not lang then
            return
          end

          local function start()
            if not vim.api.nvim_buf_is_valid(args.buf) then
              return false
            end
            if not pcall(vim.treesitter.start, args.buf, lang) then
              return false
            end
            -- Ruby's treesitter indent is poor; keep vim's regex indent for it
            if lang ~= 'ruby' then
              vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end
            return true
          end

          -- Parser missing → install it, then start (the old `auto_install = true`)
          if not start() and vim.list_contains(ts.get_available(), lang) then
            ts.install(lang):await(function()
              vim.schedule(start)
            end)
          end
        end,
      })
    end,
  },
}
