require('lazydev').setup({
  library = {
    -- tipos do vim.uv só quando o arquivo usa vim.uv
    { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
    'lazy.nvim', -- nome do plugin, o lazydev resolve via lazy.nvim

    vim.fn.expand('~/.config/nvim'),
  },
})

vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
      addonManager = { enable = false },
      completion = {
        callSnippet = 'Replace',
        keywordSnippet = 'Replace',
        displayContext = 1,
      },
      hint = {
        paramName = 'Disable',
        arrayIndex = 'Disable',
      },
      workspace = { checkThirdParty = 'Disable' },
    },
  },
})

vim.lsp.enable('lua_ls')

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('user.lua_ls', { clear = true }),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client or client.name ~= 'lua_ls' then
      return
    end

    vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
    vim.lsp.codelens.enable(true, { bufnr = args.buf })
  end,
})
