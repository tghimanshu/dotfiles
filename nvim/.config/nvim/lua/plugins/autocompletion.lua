-- autocompletion.lua — blink.cmp (replaces nvim-cmp + 5 source plugins)
--
-- Keys (same muscle memory as the old nvim-cmp setup):
--   <Tab>/<S-Tab>   next/prev item, or jump through snippet fields
--   <C-n>/<C-p>     next/prev item
--   <C-y>           accept
--   <C-Space>       open menu / toggle docs
--   <C-e>           close menu
--   <C-b>/<C-f>     scroll docs
--   <C-l>/<C-h>     jump forward/back in a snippet
--   <C-k>           toggle signature help
-- Copilot suggestions show up as regular completion items (blink-copilot).
return {
  'saghen/blink.cmp',
  version = '1.*', -- release tag → downloads the prebuilt Rust fuzzy matcher
  event = { 'InsertEnter', 'CmdlineEnter' },
  dependencies = {
    {
      'L3MON4D3/LuaSnip',
      version = 'v2.*',
      build = (function()
        -- Build step is needed for regex support in snippets.
        if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then
          return
        end
        return 'make install_jsregexp'
      end)(),
      dependencies = {
        {
          'rafamadriz/friendly-snippets',
          config = function()
            require('luasnip.loaders.from_vscode').lazy_load()
          end,
        },
      },
      opts = {},
    },
    'fang2hou/blink-copilot',
    'folke/lazydev.nvim',
  },
  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    keymap = {
      preset = 'default', -- <C-y> accept, <C-n>/<C-p>, <C-space>, <C-e>, <C-b>/<C-f>, <C-k>
      ['<Tab>'] = { 'select_next', 'snippet_forward', 'fallback' },
      ['<S-Tab>'] = { 'select_prev', 'snippet_backward', 'fallback' },
      ['<C-l>'] = { 'snippet_forward', 'fallback' },
      ['<C-h>'] = { 'snippet_backward', 'fallback' },
    },

    appearance = { nerd_font_variant = 'mono' },

    completion = {
      menu = {
        border = 'rounded',
        draw = {
          columns = { { 'kind_icon' }, { 'label', 'label_description', gap = 1 }, { 'source_name' } },
        },
      },
      documentation = { auto_show = true, auto_show_delay_ms = 200, window = { border = 'rounded' } },
    },

    signature = { enabled = true, window = { border = 'rounded' } },

    snippets = { preset = 'luasnip' },

    sources = {
      default = { 'lazydev', 'lsp', 'copilot', 'snippets', 'path', 'buffer' },
      providers = {
        lazydev = { name = 'LazyDev', module = 'lazydev.integrations.blink', score_offset = 100 },
        copilot = { name = 'Copilot', module = 'blink-copilot', score_offset = 50, async = true },
      },
    },

    -- `/`, `?` and `:` completion (was cmp-cmdline)
    cmdline = {
      keymap = { preset = 'cmdline' },
      completion = { menu = { auto_show = true } },
    },

    fuzzy = { implementation = 'prefer_rust_with_warning' },
  },
  opts_extend = { 'sources.default' },
}
