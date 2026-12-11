local map = vim.keymap.set

-- Use mini.pick for built-in selection menus.
vim.ui.select = require('mini.pick').ui_select

-- Better Around/Inside textobjects
--
-- Examples:
--  - va)  - [V]isual [A]round [)]paren
--  - yinq - [Y]ank [I]nside [N]ext [Q]uote
--  - ci'  - [C]hange [I]nside [']quote
require('mini.ai').setup {
  n_lines = 500,
  mappings = {
    -- Don't overwrite built-in `al` (whole buffer) & `il` (inner line) mappings
    around_last = 'aL',
    inside_last = 'iL',
  },
}

-- Highlight and trim trailing whitespace
require('mini.trailspace').setup()
-- Add a command to easily trim whitespace
vim.api.nvim_create_user_command('TrimWhitespace', MiniTrailspace.trim, {
  desc = 'Trim whitespace',
})

-- Split and join arguments
require('mini.splitjoin').setup()

-- Move any selection in any direction
require('mini.move').setup {
  -- stylua: ignore
  mappings = {
    -- Move visual selection
    left =  '<M-Left>',
    right = '<M-Right>',
    up =    '<M-Up>',
    down =  '<M-Down>',
  },
}
-- Also add normal/insert mode bindings
-- stylua: ignore
do
  local move = MiniMove.move_line
  map({'n', 'i'}, '<M-Left>',  function() move 'left'  end, { desc = 'Move current line left' })
  map({'n', 'i'}, '<M-Right>', function() move 'right' end, { desc = 'Move current line right' })
  map({'n', 'i'}, '<M-Up>',    function() move 'up'    end, { desc = 'Move current line up' })
  map({'n', 'i'}, '<M-Down>',  function() move 'down'  end, { desc = 'Move current line down' })
end

-- Text edit operators (e.g. evaluate text, duplicate text)
require('mini.operators').setup {
  -- Default map conflicts with `gx` (open URL)
  exchange = { prefix = '<leader>x' },
  -- Default map conflicts with `gr` (goto references)
  replace = { prefix = '' },
}

-- Go forward/backward with square brackets
require('mini.bracketed').setup {
  -- Disable the weird ones
  treesitter = { suffix = '' },
  undo = { suffix = '' },
}
-- Let `]c` fall back to default behaviour in diff mode
local function comment_or_diff(key, direction)
  return function()
    if vim.wo.diff then
      return vim.cmd.normal { vim.v.count1 .. key, bang = true }
    end
    MiniBracketed.comment(direction)
  end
end
map('n', '[c', comment_or_diff('[c', 'backward'), { desc = 'Previous comment or diff change' })
map('n', ']c', comment_or_diff(']c', 'forward'), { desc = 'Next comment or diff change' })

-- Icon provider
require('mini.icons').setup {
  style = vim.g.have_nerd_font and 'glyph' or 'ascii',
}

-- Highlight other occurrences of word under cursor
require('mini.cursorword').setup()
-- Don't highlight the actual word under the cursor
vim.api.nvim_set_hl(0, 'MiniCursorwordCurrent', {})

-- Set up terminal background synchronization
-- (prevents black borders if terminal size isn't perfectly aligned)
require('mini.misc').setup_termbg_sync { explicit_reset = true }
