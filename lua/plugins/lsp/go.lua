local function module_path(root)
  local f = io.open(vim.fs.joinpath(root, 'go.mod'), 'r')
  if not f then
    return nil
  end
  for line in f:lines() do
    local m = line:match('^%s*module%s+(%S+)')
    if m then
      f:close()
      return m
    end
  end
  f:close()
  return nil
end

vim.lsp.config('gopls', {
  -- '-remote=auto' compartilha uma instância do gopls entre vários Neovims.
  -- Para depurar, adicione temporariamente: '-rpc.trace', '-logfile=/tmp/gopls.log'
  cmd = { 'gopls', '-remote=auto' },

  -- Calcula o 'local' a partir da raiz real do projeto, não do cwd
  before_init = function(_, config)
    local mod = config.root_dir and module_path(config.root_dir)
    if mod then
      config.settings.gopls['local'] = mod
    end
  end,

  settings = {
    gopls = {
      analyses = {
        useany = true,
        shadow = true, -- pode ser barulhento com `err :=` em blocos
      },

      codelenses = {
        generate = true,
        test = true,
        tidy = true,
        vendor = true,
        regenerate_cgo = true,
        upgrade_dependency = true,
      },

      hints = {
        assignVariableTypes = true,
        compositeLiteralFields = true,
        compositeLiteralTypes = true,
        constantValues = true,
        functionTypeParameters = true,
        parameterNames = true,
        rangeVariableTypes = true,
      },

      usePlaceholders = true,
      staticcheck = true,
      vulncheck = 'Imports',
      semanticTokens = false, -- o nvim-lspconfig liga por padrão; mude para true se quiser

      directoryFilters = {
        '-**/.git',
        '-**/.idea',
        '-**/.vscode',
        '-**/.vscode-test',
        '-**/node_modules',
      },

      buildFlags = { '-tags', 'integration' },
    },
  },
})

vim.lsp.enable('gopls')

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('user.gopls', { clear = true }),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client or client.name ~= 'gopls' then
      return
    end

    vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
    vim.lsp.codelens.enable(true, { bufnr = args.buf })
  end,
})
