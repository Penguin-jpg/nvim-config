return {
  "NeogitOrg/neogit",
  dir = vim.fn.stdpath "data" .. "/lazy/neogit",
  event = "User GitFile",
  dependencies = {
    "esmuellert/codediff.nvim",
    "folke/snacks.nvim",
  },
  cmd = "Neogit",
  keys = { { "<Leader>gg", "<Cmd>Neogit<CR>", desc = "Show Neogit UI" } },
}
