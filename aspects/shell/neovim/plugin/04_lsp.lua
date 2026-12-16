vim.pack.add { { src = 'https://github.com/neovim/nvim-lspconfig' } }

for _, file in ipairs(vim.fn.readdir '/etc/nixos/aspects/shell/neovim/after/lsp') do
  local name = file:sub(1, file:find '%.lua' - 1)
  vim.lsp.enable(name)
end

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local buf = ev.buf

    vim.keymap.set('n', '<localleader>rn', vim.lsp.buf.rename, { buf = buf })
  end,
})
