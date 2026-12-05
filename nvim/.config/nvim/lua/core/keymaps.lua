-- Leader Key Configuration:
-- Set <space> as the leader key for consistency and visual identification
-- See `:help mapleader` for more information
vim.g.mapleader = ' ' -- Sets the global leader key
vim.g.maplocalleader = ' ' -- Sets the local leader key

--  See `:help vim.keymap.set()`

vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>') -- Clear highlights on search when pressing <Esc> in normal mode

-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode

-- Terminal Mode Keymaps:
-- This mapping simplifies exiting terminal mode by pressing <Esc> twice quickly. Note that this might not work in all terminal emulators or tmux setups. If it doesn't work, use the default <C-\><C-n> combination.
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode with <Esc><Esc>' })

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- NOTE: Some terminals have colliding keymaps or are not able to send distinct keycodes
-- vim.keymap.set("n", "<C-S-h>", "<C-w>H", { desc = "Move window to the left" })
-- vim.keymap.set("n", "<C-S-l>", "<C-w>L", { desc = "Move window to the right" })
-- vim.keymap.set("n", "<C-S-j>", "<C-w>J", { desc = "Move window to the lower" })
-- vim.keymap.set("n", "<C-S-k>", "<C-w>K", { desc = "Move window to the upper" })

-- Disable the spacebar key's default behavior in Normal and Visual modes
vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })

-- For conciseness
local opts = { noremap = true, silent = true }

-- Save to system clipboard
vim.keymap.set({ 'n', 'v' }, '<leader>y', '"+y', { noremap = true, silent = true, desc = 'Copy to system clipboard' })
vim.keymap.set('n', '<leader>p', '"+p', { noremap = true, silent = true, desc = 'Paste from system clipboard' })

-- save file
vim.keymap.set('n', '<C-s>', '<cmd> w <CR>', opts)

-- save file without auto-formatting
vim.keymap.set('n', '<leader>wn', '<cmd>noautocmd w <CR>', { noremap = true, silent = true, desc = 'Save file without auto-formatting' })

-- quit file
vim.keymap.set('n', '<C-q>', '<cmd> q <CR>', opts)

-- delete single character without copying into register
-- vim.keymap.set('n', 'x', '"_x', opts)

-- Vertical scroll and center
vim.keymap.set('n', '<C-d>', '<C-d>zz', opts)
vim.keymap.set('n', '<C-u>', '<C-u>zz', opts)

-- Find and center
vim.keymap.set('n', 'n', 'nzzzv', opts)
vim.keymap.set('n', 'N', 'Nzzzv', opts)

-- Resize with arrows
vim.keymap.set('n', '<Up>', ':resize -2<CR>', opts)
vim.keymap.set('n', '<Down>', ':resize +2<CR>', opts)
vim.keymap.set('n', '<Left>', ':vertical resize -2<CR>', opts)
vim.keymap.set('n', '<Right>', ':vertical resize +2<CR>', opts)

-- Buffers
vim.keymap.set('n', '<Tab>', ':bnext<CR>', opts)
vim.keymap.set('n', '<S-Tab>', ':bprevious<CR>', opts)
-- Bdelete (vim-bbye, via bufferline) closes the buffer without wrecking the window layout
vim.keymap.set('n', '<leader>x', '<cmd>Bdelete!<CR>', { noremap = true, silent = true, desc = 'e(x)it buffer' })
vim.keymap.set('n', '<leader>b', '<cmd> enew <CR>', { noremap = true, silent = true, desc = 'new (b)uffer' })

-- Window management
vim.keymap.set('n', '<leader>v', '<C-w>v', { noremap = true, silent = true, desc = 'split window (v)ertically' })
vim.keymap.set('n', '<leader>h', '<C-w>s', { noremap = true, silent = true, desc = '(s)plit window horizontally' })
vim.keymap.set('n', '<leader>se', '<C-w>=', { noremap = true, silent = true, desc = 'make (s)plit windows (e)qual width & height' })
vim.keymap.set('n', '<leader>wc', ':close<CR>', { noremap = true, silent = true, desc = '(w)indow: (c)lose current split' })

-- Navigate between splits: <C-h/j/k/l> are provided by vim-tmux-navigator (misc.lua)

-- Tabs
vim.keymap.set('n', '<leader>to', ':tabnew<CR>', { noremap = true, silent = true, desc = 'open new tab' })
vim.keymap.set('n', '<leader>tx', ':tabclose<CR>', { noremap = true, silent = true, desc = 'current (t)ab: e(x)it' })
vim.keymap.set('n', '<leader>tn', ':tabn<CR>', { noremap = true, silent = true, desc = ' go to (t)ab: (n)ext' })
vim.keymap.set('n', '<leader>tp', ':tabp<CR>', { noremap = true, silent = true, desc = ' go to (t)ab: (p)revious' })

-- Toggle line wrapping
vim.keymap.set('n', '<leader>lw', '<cmd>set wrap!<CR>', { noremap = true, silent = true, desc = 'Toggle (l)ine (w)rap' })

-- Markdown helpers
-- Toggle auto-wrap (replaces <leader>da / <leader>ea, which clashed with <leader>d and <leader>e)
vim.keymap.set('n', '<leader>ta', function()
  if vim.bo.formatoptions:find 'a' then
    vim.opt_local.formatoptions:remove 'a'
    vim.bo.textwidth = 0
    vim.notify 'Auto-wrapping disabled'
  else
    vim.opt_local.formatoptions:append 'a'
    vim.bo.textwidth = 80
    vim.notify 'Auto-wrapping enabled'
  end
end, { desc = '[T]oggle [A]uto-wrap' })
vim.keymap.set('v', '<leader>mb', 'di****<esc>hhp', { desc = 'Auto bold' })
vim.keymap.set('v', '<leader>mi', 'di**<esc>hp', { desc = 'Auto italic' })
vim.keymap.set('v', '<leader>ml', 'di[]()<esc>hhhpllli', { desc = 'Auto link' })
vim.keymap.set('v', '<leader>mc', 'di``<esc>hp', { desc = 'Auto backtick' })

-- Stay in indent mode
vim.keymap.set('v', '<', '<gv', opts)
vim.keymap.set('v', '>', '>gv', opts)

-- Keep last yanked when pasting
vim.keymap.set('v', 'p', '"_dP', opts)

-- Diagnostic keymaps
vim.keymap.set('n', '[d', function()
  vim.diagnostic.jump { count = -1, float = true }
end, { desc = 'Go to previous diagnostic message' })

vim.keymap.set('n', ']d', function()
  vim.diagnostic.jump { count = 1, float = true }
end, { desc = 'Go to next diagnostic message' })

vim.keymap.set('n', '<leader>dd', vim.diagnostic.open_float, { desc = 'Open floating (d)iagnostic message' })
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostics (q)ickfix list' })

vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv", { desc = 'Moves Line Down in Visual Selection' })
vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv", { desc = 'Moves Line Up in Visual Selection' })

-- Commenting: built-in `gc` / `gcc` (Neovim 0.10+), with the old shortcuts kept
for _, key in ipairs { '<C-_>', '<C-/>', '<C-c>' } do
  vim.keymap.set('n', key, 'gcc', { remap = true, silent = true, desc = 'Toggle comment' })
  vim.keymap.set('x', key, 'gc', { remap = true, silent = true, desc = 'Toggle comment' })
end

-- Remove Neovim's default gr* LSP maps (grn/gra/grr/gri/grt) so the `gr` (references)
-- mapping in lsp.lua fires instantly instead of waiting for 'timeoutlen'.
-- Equivalents: <leader>rn, <leader>ca, gr, gI, <leader>D
for _, key in ipairs { 'grn', 'grr', 'gri', 'grt' } do
  pcall(vim.keymap.del, 'n', key)
end
pcall(vim.keymap.del, { 'n', 'x' }, 'gra')

-- Open Tmux Sessionizer
vim.keymap.set('n', '<C-f>', '<cmd>silent !tmux neww tmux-sessionizer<CR>')

-- Debugger keymaps live in plugins/debugger.lua (they lazy-load nvim-dap)
