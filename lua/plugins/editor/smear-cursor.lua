return {
  "sphamba/smear-cursor.nvim",
  dir = vim.fn.stdpath "data" .. "/lazy/smear-cursor.nvim",
  event = "VeryLazy",
  opts = {
    hide_target_hack = true,
    cursor_color = "none",
  },
}
