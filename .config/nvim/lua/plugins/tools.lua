return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        lua_ls = {},
        bashls = {},
        pyright = {},
        ruff = {},
      },
    },
  },
  {
    "folke/noice.nvim",
    opts = { lsp = { progress = { enabled = false } } },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        python = { "ruff_format" },
      },
    },
  },
}
