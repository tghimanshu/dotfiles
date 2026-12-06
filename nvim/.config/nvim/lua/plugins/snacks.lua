-- snacks.lua — dashboard + indent guides + lazygit + zen mode, in one plugin
-- (replaces alpha-nvim, indent-blankline.nvim and lazygit.nvim)
--
-- Flicker-proofing: snacks previously "blinked" the editor. That comes from its
-- animated modules (scroll, animate, dim, indent animation, words). Here:
--   • vim.g.snacks_animate = false  → every snacks animation off globally
--   • only dashboard / indent / lazygit / zen are enabled; scroll, dim, words,
--     notifier, statuscolumn etc. stay OFF (snacks modules are opt-in)

-- ─── Konoha-flavoured dashboard (port of the old alpha.lua) ─────────────────
local function define_highlights()
  local set = vim.api.nvim_set_hl
  set(0, 'NarutoOrange', { fg = '#ff9d3c', bold = true }) -- Naruto's jumpsuit
  set(0, 'NarutoRed', { fg = '#e5484d', bold = true }) -- Uzumaki red
  set(0, 'NarutoChidori', { fg = '#a78bfa', bold = true }) -- lightning blade
  set(0, 'NarutoLeaf', { fg = '#7bd88f', bold = true }) -- the hidden leaf
  set(0, 'NarutoGold', { fg = '#facc15' }) -- sage-mode eyes
  set(0, 'NarutoMuted', { fg = '#8b93a7', italic = true })
end

-- Nerd font glyphs referenced by codepoint (keeps this file ASCII-clean).
local glyph = function(cp)
  return vim.fn.nr2char(cp)
end
local icons = {
  rocket = glyph(0xf135),
  search = glyph(0xf002),
  clock = glyph(0xf1da),
  bolt = glyph(0xf0e7),
  scroll = glyph(0xf02d),
  quill = glyph(0xf040),
  fire = glyph(0xf06d),
  leaf = glyph(0xf06c),
  cog = glyph(0xf013),
  exit = glyph(0xf08b),
  hideout = glyph(0xf07c),
}

local function random(list)
  return list[math.random(#list)]
end

local function heading(icon, text, hl)
  return { text = { { icon .. '   ' .. text, hl = hl } }, align = 'center', padding = 1 }
end

-- A key row: icon + label in the section colour, shortcut in gold on the right
local function button(key, icon, label, action, hl)
  return {
    key = key,
    action = action,
    text = {
      { icon .. '  ', hl = hl, width = 4 },
      { label, hl = hl, width = 45 },
      { key, hl = 'NarutoGold', width = 2, align = 'right' },
    },
  }
end

local greetings = {
  'welcome home, ninja.',
  'dattebayo!',
  'believe it!',
  'ready to train, shinobi?',
  'the will of fire burns bright today.',
  'a ninja sees through deception — even in code.',
}

local quotes = {
  { 'I never go back on my word. That is my ninja way!', 'Naruto Uzumaki' },
  { 'A dropout will beat a genius through hard work.', 'Rock Lee' },
  { 'Those who abandon their friends are worse than scum.', 'Kakashi Hatake' },
  { "Hard work is worthless for those that don't believe in themselves.", 'Naruto Uzumaki' },
  { "When you're sad and alone, just put your hand over your heart.", 'Naruto Uzumaki' },
  { "Failing doesn't give you a reason to give up.", 'Naruto Uzumaki' },
  { 'The moment people come to know love, they run the risk of carrying hate.', 'Obito Uchiha' },
  { 'A place where someone still thinks about you is a place you can call home.', 'Jiraiya' },
  { 'It is not the face that makes someone a monster, it is the choices they make.', 'Naruto Uzumaki' },
  { "If you don't take risks, you can't create a future.", 'Naruto Uzumaki' },
}

local function find_files()
  if vim.fn.isdirectory(vim.fn.expand '~/Workspace') == 1 then
    vim.cmd.cd '~/Workspace'
  end
  require('telescope.builtin').find_files()
end

local function dashboard_sections()
  math.randomseed(os.time())
  local quote = random(quotes)
  return {
    {
      text = {
        {
          table.concat({
            ' _   _      _      ____    _   _   _____    ___  ',
            '| \\ | |    / \\    |  _ \\  | | | | |_   _|  / _ \\ ',
            '|  \\| |   / _ \\   | |_) | | | | |   | |   | | | |',
            '| |\\  |  / ___ \\  |  _ <  | |_| |   | |   | |_| |',
            '|_| \\_| /_/   \\_\\ |_| \\_\\  \\___/    |_|    \\___/ ',
          }, '\n'),
          hl = 'NarutoOrange',
        },
      },
      align = 'center',
    },
    { text = { { '·:*  the will of fire burns in your editor  *:·', hl = 'NarutoMuted' } }, align = 'center', padding = 1 },

    heading(icons.leaf, 'Missions', 'NarutoOrange'),
    {
      gap = 1,
      padding = 1,
      button('e', icons.bolt, 'New mission  (new file)', ':ene | startinsert', 'NarutoOrange'),
      button('f', icons.search, 'Find a file', find_files, 'NarutoOrange'),
      button('r', icons.clock, 'Recent missions', ':Telescope oldfiles', 'NarutoOrange'),
      button('g', icons.rocket, 'Search the village', ':Telescope live_grep', 'NarutoOrange'),
    },

    heading(icons.scroll, 'Scrolls', 'NarutoChidori'),
    {
      gap = 1,
      padding = 1,
      button('d', icons.scroll, "Today's scroll", ':Obsidian today', 'NarutoChidori'),
      button('n', icons.quill, 'New scroll', ':Obsidian new', 'NarutoChidori'),
      button('s', icons.search, 'Search the archives', ':Obsidian search', 'NarutoChidori'),
    },

    -- Recent projects (git roots of recently opened files). Picking one cd's into it
    -- and opens the file finder. Keys are numbered 1-5.
    heading(icons.hideout, 'Hideouts', 'NarutoGold'),
    { section = 'projects', limit = 5, padding = 1 },

    heading(icons.fire, 'Village', 'NarutoLeaf'),
    {
      gap = 1,
      padding = 2,
      button('c', icons.fire, 'Hokage config', ':e $MYVIMRC | cd %:p:h', 'NarutoLeaf'),
      button('l', icons.cog, 'Jutsu manager  (Lazy)', ':Lazy', 'NarutoLeaf'),
      button('q', icons.exit, 'Retreat  (quit)', ':qa', 'NarutoRed'),
    },

    { text = { { random(greetings), hl = 'NarutoGold' } }, align = 'center' },
    { text = { { '“' .. quote[1] .. '”', hl = 'NarutoMuted' } }, align = 'center' },
    { text = { { '— ' .. quote[2], hl = 'NarutoMuted' } }, align = 'center' },
  }
end

return {
  'folke/snacks.nvim',
  priority = 1000,
  lazy = false,
  init = function()
    vim.g.snacks_animate = false -- no animations anywhere (they caused the flicker)
    define_highlights()
    vim.api.nvim_create_autocmd('ColorScheme', {
      group = vim.api.nvim_create_augroup('naruto-dashboard-hl', { clear = true }),
      callback = define_highlights,
    })
  end,
  ---@type snacks.Config
  opts = {
    dashboard = {
      enabled = true,
      width = 50,
      sections = dashboard_sections(),
    },
    indent = {
      enabled = true,
      indent = { char = '▏' },
      scope = { enabled = true, char = '▏' },
      animate = { enabled = false },
    },
    lazygit = { enabled = true },
    -- zen: one centred buffer, everything else hidden. No dimming (keeps all text at full contrast)
    zen = {
      enabled = true,
      toggles = { dim = false, git_signs = false, diagnostics = false },
      win = { width = 100, backdrop = { transparent = false } },
    },
  },
  keys = {
    {
      '<leader>z',
      function()
        Snacks.zen()
      end,
      desc = 'Zen mode (toggle)',
    },
    {
      '<leader>gg',
      function()
        Snacks.lazygit()
      end,
      desc = 'Lazygit',
    },
    {
      '<leader>gl',
      function()
        Snacks.lazygit.log_file()
      end,
      desc = 'Lazygit: current file history',
    },
  },
  config = function(_, opts)
    require('snacks').setup(opts)
    -- keep the old :LazyGit command for muscle memory
    vim.api.nvim_create_user_command('LazyGit', function()
      Snacks.lazygit()
    end, { desc = 'Open lazygit' })
  end,
}
