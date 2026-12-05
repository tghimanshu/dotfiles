-- lint.lua — nvim-lint for linters that have no language server
-- (replaces none-ls; JS/TS linting moved to the `eslint` LSP in lsp.lua)
-- Linters are installed by mason-tool-installer (lsp.lua).
return {
  'mfussenegger/nvim-lint',
  event = { 'BufReadPost', 'BufNewFile', 'BufWritePost' },
  config = function()
    local lint = require 'lint'
    lint.linters_by_ft = {
      make = { 'checkmake' },
      dockerfile = { 'hadolint' },
    }

    vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
      group = vim.api.nvim_create_augroup('nvim-lint', { clear = true }),
      callback = function()
        if vim.bo.modifiable then
          lint.try_lint()
        end
      end,
    })
  end,
}
