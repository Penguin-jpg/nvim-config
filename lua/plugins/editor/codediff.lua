return {
  "esmuellert/codediff.nvim",
  dir = vim.fn.stdpath "data" .. "/lazy/codediff.nvim",
  event = "User GitFile",
  cmd = "CodeDiff",
  dependencies = { "MunifTanjim/nui.nvim" },
  opts = {},
}
