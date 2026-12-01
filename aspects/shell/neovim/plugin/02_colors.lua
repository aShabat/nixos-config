vim.pack.add { { src = 'https://github.com/nvim-mini/mini.nvim' } }
vim.cmd 'colors randomhue'

local H = {}
H.palette = require('mini.hues').get_palette()
H.hl_configs = {
  LeapLabel = { opts = { fg = H.palette.fg_edge, bg = H.palette.bg } },
  LeapBackdrop = { opts = { italic = false }, overwrite = true },
  Comment = { opts = { italic = true } },
  Constant = { opts = { bold = true } },
  Conditional = { opts = { italic = true } },
  Repeat = { opts = { italic = true } },
  Keyword = { opts = { italic = true } },
  String = { opts = { italic = true, bold = true } },
  Boolean = { opts = { bold = true } },
}

for group, config in pairs(H.hl_configs) do
  local opts = config.opts
  if not config.overwrite then
    opts = vim.tbl_deep_extend('force', vim.api.nvim_get_hl(0, { name = group }), opts)
  end
  vim.api.nvim_set_hl(0, group, opts)
end
