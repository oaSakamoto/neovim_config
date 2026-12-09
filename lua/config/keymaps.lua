local opts = { noremap = true, silent = true }

local function opts_with_desc(desc)
  return vim.tbl_extend('force', opts, { desc = desc })
end

local set = vim.keymap.set

--Oil
local function oil_float()
  require('oil').toggle_float()
end
set('n', '-', '<CMD>Oil<CR>', { desc = 'Abrir Oil no diretório do arquivo atual' })
set('n', '<Leader>-', oil_float, { desc = 'Abrir Oil em janela flutuante' })

-- nvim
set('n', '<Leader>e', vim.diagnostic.open_float, opts_with_desc('Ver erro LSP'))

local function wl_copy()
  local content = vim.fn.getreg('0')
  if vim.fn.has('wsl') == 1 then
    vim.fn.system('clip.exe', content)
  else
    vim.fn.system('wl-copy', content)
  end
end

set('n', '<Leader>y', wl_copy, opts_with_desc('Copia último yank para o clipboard'))

vim.keymap.set('i', '<Tab>', function()
  local col = vim.fn.col('.')
  local next_char = vim.fn.getline('.'):sub(col, col)
  if next_char:match('[%)%]%}"\'`>]') then
    return '<C-g>U<Right>' -- <C-g>U preserva o undo e o "."
  end
  return '<Tab>'
end, { expr = true, desc = 'Tabout' })
