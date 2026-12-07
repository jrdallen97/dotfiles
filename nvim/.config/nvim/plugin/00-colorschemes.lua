-- Soothing pastel colourscheme
require('catppuccin').setup {
  flavour = 'macchiato',
  dim_inactive = {
    enabled = true,
    shade = 'dark',
    percentage = 0.1,
  },
  integrations = {
    blink_cmp = true,
    fidget = true,
    grug_far = true,
    which_key = true,
  },
  highlight_overrides = {
    macchiato = function(colors)
      return {
        -- Override column colour using the colour for CursorLine
        ColorColumn = { bg = '#303347' },

        -- Override cursor column to match cursor line
        CursorColumn = { bg = '#303347' },

        -- Make markdown links look nicer when concealed
        ['@markup.link.label.markdown_inline'] = { fg = colors.blue, underline = true },

        -- Darker background for Markdown headings and horizontal rules
        MarkdownLine = { bg = colors.mantle },
      }
    end,
  },
}

vim.cmd.colorscheme(vim.g.dark_scheme)
