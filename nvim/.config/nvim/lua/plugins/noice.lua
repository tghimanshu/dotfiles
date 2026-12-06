-- noice.lua — the ':' command line, search and messages in a big centred popup
-- instead of the small line at the bottom. No nvim-notify, so no animations.
return {
  'folke/noice.nvim',
  event = 'VeryLazy',
  dependencies = { 'MunifTanjim/nui.nvim' },
  opts = {
    cmdline = { view = 'cmdline_popup' }, -- centred box for : and / ?
    messages = { view = 'mini', view_error = 'mini', view_warn = 'mini' },
    lsp = {
      -- LSP hover/signature docs rendered as proper markdown
      override = {
        ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
        ['vim.lsp.util.stylize_markdown'] = true,
      },
      progress = { enabled = false }, -- fidget.nvim already shows LSP progress
    },
    presets = {
      bottom_search = false, -- / and ? use the centred popup too
      command_palette = true, -- cmdline and its completion menu together, centred
      long_message_to_split = true, -- long output opens in a split you can scroll
      lsp_doc_border = true, -- border around hover docs
    },
    views = {
      cmdline_popup = { position = { row = '40%', col = '50%' }, size = { width = 70 } },
    },
  },
}
