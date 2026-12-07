return {
  'stevearc/oil.nvim',
  lazy = false,
  opts = {},
  depedencies = {
    'nvim-tree/nvim-web-devicons',
  },
  config = function ()
    require('oil').setup({
      columns = {'icon'},
      keymaps = {
	['<C-h>'] = false,
	['<M-h>'] = 'actions.select_split',
      },
      view_option = {
	show_hidden = true,
      },
      skip_confirm_for_simple_edits = true,
    })
  end,
}
