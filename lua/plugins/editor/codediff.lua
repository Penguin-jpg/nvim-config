return {
  "esmuellert/codediff.nvim",
  dir = vim.fn.stdpath "data" .. "/lazy/codediff.nvim",
  event = "User GitFile",
  cmd = "CodeDiff",
  dependencies = { "MunifTanjim/nui.nvim" },
  opts = {},
  keys = {
    { "<Leader>gd", "<Cmd>CodeDiff<CR>", desc = "Show diffview" },
  },
}
