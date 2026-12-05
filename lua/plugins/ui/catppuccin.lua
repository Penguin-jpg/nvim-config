return {
  "catppuccin/nvim",
  dir = vim.fn.stdpath "data" .. "/lazy/catppuccin",
  name = "catppuccin",
  lazy = true,
  priority = 1000,
  init = function()
    vim.api.nvim_create_autocmd("ColorScheme", {
      pattern = "catppuccin*",
      callback = function()
        local colors = require("catppuccin.palettes").get_palette "mocha"
        local utils = require "catppuccin.utils.colors"
        vim.api.nvim_set_hl(0, "RenderMarkdownInlineHighlight", {
          fg = colors.text,
          bg = utils.blend(colors.yellow, colors.base, 0.50),
        })
        vim.api.nvim_set_hl(0, "@markup.strikethrough", {
          fg = colors.overlay1,
          strikethrough = true,
        })
      end,
    })

    vim.cmd "colorscheme catppuccin-mocha"
  end,
  opts = {
    background = {
      light = "latte",
      dark = "mocha",
    },
    term_colors = true,
    dim_inactive = {
      enabled = false,
      shade = "dark",
      percentage = 0.15,
    },
    no_underline = true,
    default_integrations = false,
    integrations = {
      blink_cmp = true,
      blink_pairs = true,
      dap = true,
      dap_ui = true,
      diffview = true,
      grug_far = true,
      gitsigns = true,
      lsp_trouble = true,
      markdown = true,
      mason = true,
      native_lsp = {
        enabled = true,
        virtual_text = {
          errors = { "italic" },
          hints = { "italic" },
          warnings = { "italic" },
          information = { "italic" },
          ok = { "italic" },
        },
        underlines = {
          errors = { "underline" },
          hints = { "underline" },
          warnings = { "underline" },
          information = { "underline" },
          ok = { "underline" },
        },
        inlay_hints = {
          background = false,
        },
      },
      render_markdown = true,
      semantic_tokens = true,
      treesitter = true,
      which_key = true,
    },
    color_overrides = {
      mocha = {
        rosewater = "#ea6962",
        flamingo = "#ea6962",
        red = "#ea6962",
        maroon = "#ea6962",
        pink = "#d3869b",
        mauve = "#d3869b",
        peach = "#e78a4e",
        yellow = "#d8a657",
        green = "#a9b665",
        teal = "#89b482",
        sky = "#89b482",
        sapphire = "#89b482",
        blue = "#7daea3",
        lavender = "#7daea3",
        text = "#ebdbb2",
        subtext1 = "#d5c4a1",
        subtext0 = "#bdae93",
        overlay2 = "#a89984",
        overlay1 = "#928374",
        overlay0 = "#595959",
        surface2 = "#4d4d4d",
        surface1 = "#404040",
        surface0 = "#292929",
        base = "#1d2021",
        mantle = "#191b1c",
        crust = "#141617",
      },
    },
  },
  specs = {
    {
      "akinsho/bufferline.nvim",
      opts = function(_, opts)
        return vim.tbl_extend("force", opts, { highlights = require("catppuccin.special.bufferline").get_theme() })
      end,
    },
  },
}
