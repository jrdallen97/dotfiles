local augend = require 'dial.augend'

-- Enhanced increment/decrement plugin for Neovim
require('dial.config').augends:register_group {
  default = {
    -- Numbers
    augend.integer.alias.decimal,

    -- Letters
    augend.constant.alias.alpha,
    augend.constant.alias.Alpha,

    -- Date/time
    augend.date.alias['%Y/%m/%d'],
    augend.date.alias['%Y-%m-%d'],
    augend.date.alias['%H:%M:%S'],
    augend.date.alias['%H:%M'],

    -- Days of the week (not using the preset because I want it case-insensitive)
    augend.constant.new {
      elements = {
        'Monday',
        'Tuesday',
        'Wednesday',
        'Thursday',
        'Friday',
        'Saturday',
        'Sunday',
      },
      word = true,
      cyclic = true,
      preserve_case = true,
    },
    augend.constant.new {
      elements = { 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun' },
      word = true,
      cyclic = true,
      preserve_case = true,
    },

    -- Programming
    augend.constant.alias.bool,
    augend.constant.alias.Bool,

    -- Misc
    augend.semver.alias.semver,
    augend.misc.alias.markdown_header,
    augend.hexcolor.new { case = 'prefer_upper' },
  },
}

local map = vim.keymap.set
-- stylua: ignore
do
  map({ 'n', 'x' }, '<C-a>',  '<Plug>(dial-increment)',   { desc = 'Increment' })
  map({ 'n', 'x' }, '<C-x>',  '<Plug>(dial-decrement)',   { desc = 'Decrement' })
  map({ 'x' },      'g<C-a>', '<Plug>(dial-g-increment)', { desc = 'gIncrement' })
  map({ 'x' },      'g<C-x>', '<Plug>(dial-g-decrement)', { desc = 'gDecrement' })
end
