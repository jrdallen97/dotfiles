local map = vim.keymap.set
local cmd = vim.api.nvim_create_user_command

-- Session management (read, write, delete)
require('mini.sessions').setup {
  -- Whether to read default session if Neovim opened without file arguments
  autoread = false,

  -- Whether to print session path after action
  verbose = { read = true, write = true, delete = true },
}

-- Save/create session
cmd('Save', function(opts)
  MiniSessions.write(opts.fargs[1])
end, { nargs = '?', desc = 'mini.sessions: Save/create session' })
-- Save/create local session
cmd('SaveLocal', function()
  MiniSessions.write('Session.vim', { force = true })
end, { nargs = 0, desc = 'mini.sessions: Save/create local session' })
-- Session picker (`<C-x>` to delete)
cmd('Sessions', function()
  local name_width = 0
  require 'snacks.picker' {
    title = 'Sessions',
    finder = function()
      local sessions = vim.tbl_values(MiniSessions.detected)
      table.sort(sessions, function(a, b)
        local a_time = a.type == 'local' and math.huge or a.modify_time
        local b_time = b.type == 'local' and math.huge or b.modify_time
        return a_time > b_time
      end)
      name_width = 0
      return vim.tbl_map(function(item)
        name_width = math.max(name_width, vim.fn.strdisplaywidth(item.name))
        return {
          text = item.name,
          type = item.type,
          timestamp = os.date('%Y-%m-%d %H:%M', item.modify_time),
        }
      end, sessions)
    end,
    format = function(item)
      local align = Snacks.picker.util.align
      return {
        { align(item.text, name_width + 2) },
        { align(item.type, 8), 'Comment' },
        { item.timestamp, 'Comment' },
      }
    end,
    layout = { hidden = { 'preview' } },
    confirm = function(_, item)
      MiniSessions.read(item.text)
    end,
    actions = {
      delete_session = function(picker, item)
        MiniSessions.delete(item.text)
        picker:refresh()
      end,
    },
    win = {
      input = {
        keys = {
          ['<C-x>'] = { 'delete_session', mode = { 'n', 'i' } },
        },
      },
      list = {
        keys = {
          ['<C-x>'] = 'delete_session',
        },
      },
    },
  }
end, { desc = 'mini.sessions: List sessions' })
-- Also add a keymap
map('n', '<leader>hs', '<cmd>Sessions<cr>', { desc = 'Sessions' })
