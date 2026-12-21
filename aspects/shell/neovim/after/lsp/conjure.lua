local lsp_item_kind = {
  Text = 1,
  Method = 2,
  Function = 3,
  Constructor = 4,
  Field = 5,
  Variable = 6,
  Class = 7,
  Interface = 8,
  Module = 9,
  Property = 10,
  Unit = 11,
  Value = 12,
  Enum = 13,
  Keyword = 14,
  Snippet = 15,
  Color = 16,
  File = 17,
  Reference = 18,
  Folder = 19,
  EnumMember = 20,
  Constant = 21,
  Struct = 22,
  Event = 23,
  Operator = 24,
  TypeParameter = 25,
}
local kind_tbl = {
  ['boolean'] = lsp_item_kind.Value,
  ['function'] = lsp_item_kind.Function,
  ['nil'] = lsp_item_kind.Value,
  ['number'] = lsp_item_kind.Value,
  ['string'] = lsp_item_kind.Value,
  ['table'] = lsp_item_kind.Struct,
  ['class'] = lsp_item_kind.Class,
  ['keyword'] = lsp_item_kind.Keyword,
  ['local'] = lsp_item_kind.Variable,
  ['macro'] = lsp_item_kind.Function,
  ['namespace'] = lsp_item_kind.Module,
  ['resource'] = lsp_item_kind.File,
  ['static-method'] = lsp_item_kind.Method,
  ['variable'] = lsp_item_kind.Variable,
  ['var'] = lsp_item_kind.Variable,
  ['field'] = lsp_item_kind.Field,
  ['static-field'] = lsp_item_kind.Field,
  ['special-form'] = lsp_item_kind.Keyword,
  ['constructor'] = lsp_item_kind.Constructor,
}
local function to_lsp(items)
  local completions = {}
  for _, item in ipairs(items) do
    completions[#completions + 1] = {
      label = item.word,
      detail = item.menu,
      documentation = item.info,
      kind = kind_tbl[item.kind],
    }
  end
  return completions
end
local function conjure_lsp(dispatchers)
  local client = require 'conjure.client'
  local config = require 'conjure.config'

  local closing = false
  local request_id = 0

  local srv = {}

  function srv.request(method, params, callback)
    if method == 'initialize' then
      callback(nil, {
        capabilities = {
          completionProvider = { triggerCharacters = { '/', '.', ':' } },
        },
      })
    elseif method == 'textDocument/completion' then
      local buf = vim.uri_to_bufnr(params.textDocument.uri)
      vim.fn.bufload(buf)
      local line = vim.fn.getbufoneline(buf, params.position.line + 1)
      local before =
        line:sub(1, vim.str_byteindex(line, 'utf-16', params.position.character, false))
      local prefix = vim.api.nvim_buf_call(
        buf,
        function() return vim.fn.matchstr(before, '\\k\\+$') end
      )

      client['with-filetype'](vim.bo[buf].filetype, function()
        local last = config['get-in'] { 'extract', 'context_header_lines' }
        local header = table.concat(vim.api.nvim_buf_get_lines(buf, 0, last, false), '\n')
        local context = vim.b[buf]['conjure#context']
        if not context then
          local pat = client.get 'context-pattern'
          local ctx_fn = client.get 'context'
          local fn = pat and function(s) return s:match(pat) end or ctx_fn
          context = fn and fn(header) or nil
        end
        if
          not pcall(client.call, 'completions', {
            prefix = prefix,
            context = context,
            cb = function(items)
              callback(nil, { isIncomplete = true, items = to_lsp(items or {}) })
            end,
            ['file-path'] = vim.uri_to_fname(params.textDocument.uri),
          })
        then
          callback(nil, { isIncomplete = true, items = {} })
        end
      end)
    else
      callback(nil, nil)
    end
    request_id = request_id + 1
    return true, request_id
  end
  function srv.notify(method, _)
    if method == 'exit' then dispatchers.on_exit(0, 15) end
  end
  function srv.is_closing() return closing end
  function srv.terminate() closing = true end
  return srv
end

return {
  cmd = conjure_lsp,
  filetypes = vim.g['conjure#filetypes'],
}
