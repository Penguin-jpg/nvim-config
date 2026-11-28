return {
  "esmuellert/codediff.nvim",
  event = "User GitFile",
  cmd = "CodeDiff",
  dependencies = { "MunifTanjim/nui.nvim" },
  opts = {},
  keys = {
    { "<Leader>gd", "<Cmd>CodeDiff<CR>", desc = "Show diffview" },
  },
}
