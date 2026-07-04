do
  vim.pack.add { { src = 'https://codeberg.org/evergarden/nvim.git', name = 'evergarden' } }

  require('evergarden').setup {
    theme = {
      variant = 'winter', -- 'winter'|'fall'|'spring'|'summer'
      accent = 'green',
    },
    editor = {
      transparent_background = true,
      sign = { color = 'none' },
      float = {
        color = 'mantle',
        solid_border = false,
      },
      completion = {
        color = 'surface0',
      },
    },
  }

  vim.cmd.colorscheme 'evergarden-winter'
end

-- vim.pack.add { 'https://github.com/rebelot/kanagawa.nvim' }
-- vim.cmd.colorscheme("kanagawa")

-- vim.pack.add { 'https://github.com/AlexvZyl/nordic.nvim' }
-- vim.cmd.colorscheme('nordic')
