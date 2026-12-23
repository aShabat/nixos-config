-- nixpkgs:tree-sitter
vim.pack.add {
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter' },
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter-context' },
  { src = 'https://github.com/hiphish/rainbow-delimiters.nvim' },
}
local nvim_treesitter = require 'nvim-treesitter'

nvim_treesitter.install({ 'nix', 'lua', 'fennel', 'c', 'vim', 'vimdoc', 'query' }, {})
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    if ev.data.spec.name == 'nvim-treesitter' and ev.data.kind ~= 'delete' then
      require('nvim-treesitter').update()
    end
  end,
})

local group = vim.api.nvim_create_augroup('user.treesitter', { clear = true })

local filetypes = {}
for _, language in ipairs(nvim_treesitter.get_installed()) do
  for _, filetype in ipairs(vim.treesitter.language.get_filetypes(language)) do
    filetypes[#filetypes + 1] = filetype
  end
end

vim.api.nvim_create_autocmd('FileType', {
  pattern = filetypes,
  callback = function()
    vim.treesitter.start()
    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    return nil
  end,
  group = group,
})

require('treesitter-context').setup { separator = '.' }

vim.keymap.set('n', 'gC', function()
  local tc = require 'treesitter-context'
  return tc.go_to_context(vim.v.count1)
end, { silent = true })

vim.g.rainbow_delimiters = { blacklist = { 'vim', 'vimdoc' } }
