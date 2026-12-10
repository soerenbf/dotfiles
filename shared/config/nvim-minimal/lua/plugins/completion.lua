vim.opt.completeopt = { 'menuone', 'noinsert', 'fuzzy', 'popup' }

vim.keymap.set('i', '<C-Space>', vim.lsp.completion.get, { desc = 'LSP completion' })

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('native-lsp-completion', { clear = true }),
  callback = function(event)
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if client and client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, event.buf, { autotrigger = true })
    end
  end,
})
