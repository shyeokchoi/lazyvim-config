vim.keymap.set("n", "<leader>hn", function()
  require("gitsigns").nav_hunk("next")
end, { desc = "Next hunk" })

vim.keymap.set("n", "<leader>hp", function()
  require("gitsigns").nav_hunk("prev")
end, { desc = "Previous hunk" })

vim.keymap.set("n", "<leader>hv", function()
  require("gitsigns").preview_hunk()
end, { desc = "Preview hunk" })

vim.keymap.set("n", "<leader>hs", function()
  require("gitsigns").stage_hunk()
end, { desc = "Stage hunk" })

vim.keymap.set("n", "<leader>hr", function()
  require("gitsigns").reset_hunk()
end, { desc = "Reset hunk" })

return {
  {
    "folke/flash.nvim",
    keys = {
      { "s", mode = { "n", "x", "o" }, false },
      { "S", mode = { "n", "x", "o" }, false },
    },
  },
}
