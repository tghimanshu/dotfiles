-- In after/ so it runs AFTER Neovim's built-in markdown ftplugin (which resets formatoptions).
-- Runs once per markdown buffer, so everything here must be buffer-local
-- (no global options, no autocmds — those would pile up on every buffer).
-- Highlighting comes from treesitter (+ markview); regex syntax=pandoc is no longer used.

vim.opt_local.wrap = true
vim.opt_local.textwidth = 80
vim.opt_local.formatoptions:append 'ra' -- continue lists/quotes, auto-reflow (toggle: <leader>ta)
vim.opt_local.iskeyword:append '-' -- treat hyphenated-words as one word in prose

vim.keymap.set('n', 'j', 'gj', { buffer = true, silent = true })
vim.keymap.set('n', 'k', 'gk', { buffer = true, silent = true })
