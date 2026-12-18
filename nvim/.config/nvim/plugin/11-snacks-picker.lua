local p = Snacks.picker

-- Add shorthands for some longer picker invocations
local errors_buffer = function()
  p.diagnostics_buffer { severity = vim.diagnostic.severity.ERROR }
end
local errors = function()
  p.diagnostics { severity = vim.diagnostic.severity.ERROR }
end
local directories = function()
  p.files {
    cmd = 'fd',
    args = { '--type', 'd' },
    transform = function(item)
      -- Filter out non-directories since the it always adds `--type f` -_-
      return vim.fn.isdirectory(item.file) == 1
    end,
    layout = { hidden = { 'preview' } },
    -- TODO: Add keybind to chain into another search?
  }
end
local local_files = function()
  p.files { cwd = vim.fn.expand '%:p:h' }
end
local local_grep = function()
  p.grep { cwd = vim.fn.expand '%:p:h' }
end
local grep_WORD = function()
  p.grep_word {
    search = function(picker)
      return picker.visual and picker.visual.text or vim.fn.expand '<cWORD>'
    end,
  }
end

local map = function(key, func, desc, mode)
  vim.keymap.set(mode or 'n', key, func, { desc = desc })
end

-- Set up keymaps - see `:h snacks-pickers-sources`
-- stylua: ignore
do
  -- Misc
  map('<leader><leader>', p.buffers,    'Switch buffers')
  map('<leader>/',        p.lines,      'This buffer')
  map('<leader>gg',       p.git_status, 'Status')
  map('<leader>fr',       p.resume,     'Resume previous search')
  map('<leader>sr',       p.resume,     'Resume previous search')

  -- Search Help
  map('<leader>hh', p.help,         'Help')
  map('<leader>hc', p.commands,     'Commands')
  map('<leader>hk', p.keymaps,      'Keybinds')
  map('<leader>hp', p.pickers,      'Pickers')
  map('<leader>ht', p.colorschemes, 'Themes/colourschemes')
  map('<leader>hi', p.icons,        'Icons/emojis')

  -- Find files/directories
  map('<leader>ff', p.files,     'Global (all files)')
  map('<leader>fl', local_files, 'Local (current dir)')
  map('<leader>fo', p.recent,    'Oldfiles (recent files)')
  map('<leader>fd', directories, 'Directories')

  -- Search for strings (lines, contents, etc)
  map('<leader>ss', p.grep,         'Global (all files)')
  map('<leader>sl', local_grep,     'Local (current dir)')
  map('<leader>sb', p.grep_buffers, 'All buffers')

  -- Search for current word/visual selection
  map('<leader>sw', p.grep_word, 'Current word', { 'n', 'x' })
  map('<leader>sW', grep_WORD,   'Current WORD', { 'n', 'x' })

  -- Diagnostics/errors
  map('<leader>dd', p.diagnostics_buffer, 'Diagnostics (buffer)')
  map('<leader>dD', p.diagnostics,        'Diagnostics (global)')
  map('<leader>de', errors_buffer,        'Errors (buffer)')
  map('<leader>dE', errors,               'Errors (global)')

  -- Search/Find within my nvim config
  local config = vim.fn.stdpath 'config'
  map('<leader>fv', function() p.files { cwd = config } end, 'Vim config')
  map('<leader>sv', function() p.grep  { cwd = config } end, 'Vim config')

  -- Search/Find within my notes directory
  map('<leader>fn', function() p.files { cwd = '~/notes' } end, 'Notes')
  map('<leader>sn', function() p.grep  { cwd = '~/notes' } end, 'Notes')
end
