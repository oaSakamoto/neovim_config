return {
  "rebelot/kanagawa.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("kanagawa").setup({
      compile = false,
      undercurl = true,
      commentStyle = { italic = true },
      functionStyle = {},
      keywordStyle = { italic = true },
      statementStyle = {bold = true},
      typeStyle = {},
      transparent = true,
      colors = {
        theme = {
	  all = {
	    ui = {
	      bg_gutter = "none"
	    }
	  }
	}
      },
      dimInactive = false,
      terminalColors = true,
      theme = "dragon",
      background = {
	dark = "dragon",
	light = "lotus",
      },
    })
    vim.cmd.colorscheme("kanagawa")
  end
}
