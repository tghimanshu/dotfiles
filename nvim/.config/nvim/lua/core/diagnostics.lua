-- Diagnostics configuration and editor utilities

local border = 'rounded'

-- Prevent LSP from overwriting treesitter color settings
-- https://github.com/NvChad/NvChad/issues/1907
vim.hl.priorities.semantic_tokens = 95 -- Or any number lower than 100, treesitter's priority level

-- End-of-line diagnostic text. `current_line = false` hides it on the cursor line,
-- where the full message is drawn underneath instead (virtual_lines below).
local virtual_text = {
  current_line = false,
  prefix = '●',
  spacing = 2,
  -- Add a custom format function to show error codes
  format = function(diagnostic)
    local code = diagnostic.code and string.format('[%s]', diagnostic.code) or ''
    return string.format('%s %s', code, diagnostic.message)
  end,
}

-- Appearance of diagnostics
vim.diagnostic.config {
  virtual_text = virtual_text,
  virtual_lines = { current_line = true }, -- full message under the cursor line (toggle: <leader>td)
  underline = false,
  update_in_insert = false, -- don't flash errors on half-typed code
  float = {
    source = 'if_many',
    border = border,
    header = '',
    prefix = '',
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '\u{f057} ', -- x-circle
      [vim.diagnostic.severity.WARN] = '\u{f071} ', -- warning triangle
      [vim.diagnostic.severity.INFO] = '\u{f05a} ', -- info circle
      [vim.diagnostic.severity.HINT] = '󰌵 ',
    },
  },
}

-- Toggle the under-the-line diagnostic messages
-- (off = classic end-of-line text on every line, including the cursor line)
vim.keymap.set('n', '<leader>td', function()
  local on = not vim.diagnostic.config().virtual_lines
  if on then
    virtual_text.current_line = false -- cursor line gets the virtual line instead
  else
    virtual_text.current_line = nil -- show end-of-line text on every line
  end
  vim.diagnostic.config {
    virtual_lines = on and { current_line = true } or false,
    virtual_text = virtual_text,
  }
  vim.notify('Diagnostic lines ' .. (on and 'on' or 'off'))
end, { desc = '[T]oggle [D]iagnostic lines' })

-- Make diagnostic virtual text background transparent, applied on every colorscheme change
vim.api.nvim_create_autocmd('ColorScheme', {
  desc = 'Keep DiagnosticVirtualText background transparent',
  group = vim.api.nvim_create_augroup('diagnostics-transparent-bg', { clear = true }),
  callback = function()
    vim.cmd 'highlight DiagnosticVirtualText guibg=NONE'
  end,
})

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})
