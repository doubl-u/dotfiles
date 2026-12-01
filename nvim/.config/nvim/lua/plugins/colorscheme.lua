return {
  -- 1. Install the miasma plugin repo
  {
    "xero/miasma.nvim",
    lazy = false,
    priority = 1000, -- Make sure it loads before other plugins
  },

  -- 2. Tell LazyVim to use it as the default colorscheme
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "miasma",
    },
  },
}
