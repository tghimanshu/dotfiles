-- copilot.lua — GitHub Copilot via copilot.lua (Lua port of copilot.vim)
-- Inline ghost-text and the panel are disabled: suggestions appear inside the
-- blink.cmp menu instead (see autocompletion.lua → blink-copilot source), so
-- there's no <Tab> fight between Copilot and completion.
-- Auth is shared with copilot.vim (~/.config/github-copilot), so no re-login needed.
-- Commands: :Copilot auth | status | disable | enable
return {
  'zbirenbaum/copilot.lua',
  cmd = 'Copilot',
  event = 'InsertEnter',
  opts = {
    suggestion = { enabled = false },
    panel = { enabled = false },
    filetypes = {
      markdown = true,
      help = false,
    },
  },
}
