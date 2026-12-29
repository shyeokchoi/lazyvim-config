return {
  "sindrets/diffview.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    { "<leader>gD", "<cmd>DiffviewOpen<cr>", desc = "Open Git Diff View" },
    { "<leader>gC", "<cmd>DiffviewClose<cr>", desc = "Close Git Diff View" },
  },
  opts = {
    hooks = {
      diff_buf_win_enter = function()
        vim.opt_local.wrap = true
      end,
    },
  },
}
