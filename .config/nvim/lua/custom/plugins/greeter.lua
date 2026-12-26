vim.pack.add { 'https://github.com/goolord/alpha-nvim' }

local alpha = require('alpha')
local dashboard = require('alpha.themes.dashboard')

-- ASCII art header
dashboard.section.header.val = {
  [[                                                     ]],
  [[  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗ ]],
  [[  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║ ]],
  [[  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║ ]],
  [[  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║ ]],
  [[  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║ ]],
  [[  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝ ]],
  [[                                                     ]],
}

-- Menu buttons
dashboard.section.buttons.val = {
  dashboard.button('f', '   Find file',       ':Telescope find_files <CR>'),
  dashboard.button('n', '   New file',        ':enew <CR>'),
  dashboard.button('r', '   Recent files',    ':Telescope oldfiles <CR>'),
  dashboard.button('g', '   Find word',       ':Telescope live_grep <CR>'),
  dashboard.button('c', '   Config',          ':e $MYVIMRC <CR>'),
  dashboard.button('s', '   Restore session', ':lua require("persistence").load() <CR>'),
  dashboard.button('q', '   Quit',            ':qa <CR>'),
}

-- Footer with plugin count + startup time
local function footer()
  local stats = require('vim.pack').get
  local plugins = 0
  local ok, list = pcall(function() return vim.pack.get() end)
  if ok and list then plugins = #list end

  local datetime = os.date('%Y-%m-%d   %H:%M:%S')
  local version = vim.version()
  local v = string.format('v%d.%d.%d', version.major, version.minor, version.patch)

  return {
    '',
    '  ' .. plugins .. ' plugins loaded   •   ' .. v,
    '  ' .. datetime,
  }
end

dashboard.section.footer.val = footer()

-- Highlighting
dashboard.section.header.opts.hl = 'AlphaHeader'
dashboard.section.buttons.opts.hl = 'AlphaButtons'
dashboard.section.footer.opts.hl = 'AlphaFooter'

vim.api.nvim_create_autocmd('ColorScheme', {
  callback = function()
    vim.api.nvim_set_hl(0, 'AlphaHeader', { fg = '#89b4fa', bold = true })
    vim.api.nvim_set_hl(0, 'AlphaButtons', { fg = '#cdd6f4' })
    vim.api.nvim_set_hl(0, 'AlphaFooter', { fg = '#6c7086', italic = true })
  end,
})
vim.api.nvim_set_hl(0, 'AlphaHeader', { fg = '#89b4fa', bold = true })
vim.api.nvim_set_hl(0, 'AlphaButtons', { fg = '#cdd6f4' })
vim.api.nvim_set_hl(0, 'AlphaFooter', { fg = '#6c7086', italic = true })

-- Layout spacing
dashboard.config.layout = {
  { type = 'padding', val = 2 },
  dashboard.section.header,
  { type = 'padding', val = 2 },
  dashboard.section.buttons,
  { type = 'padding', val = 1 },
  dashboard.section.footer,
}

alpha.setup(dashboard.config)
