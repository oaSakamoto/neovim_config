return {
  "neovim/nvim-lspconfig",
  dependencies = {
    {
      "folke/lazydev.nvim",
      ft = "lua",
    },
    {
      "mason-org/mason.nvim",
      opts = {},
    },
  },
  lazy = false,
  config = function()
  end
}
