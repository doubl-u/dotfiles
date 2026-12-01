return {
  -- 1. Setup Hardtime (Key Spam Lockout)
  {
    "m4xshen/hardtime.nvim",
    event = "VeryLazy",
    dependencies = { "MunifTanjim/nui.nvim" },
    opts = {
      enabled = false, -- Keeps it dead at startup
      notification = true, -- Stops the out-of-scope floating cards; prints cleanly to the bottom status line instead
    },
  },

  -- 2. Setup Precognition (Grey Jump Path Hints)
  {
    "tris203/precognition.nvim",
    event = "VeryLazy",
    opts = {
      startVisible = false, -- FIXED: Exact camelCase key to force it dead on launch
      targetedMotionHints = {
        enabled = false, -- Keeps orange fFtT keys completely disabled
      },
    },
    init = function()
      -- Track the state so we can toggle back and forth
      local is_hard_mode = false

      -- KEY MAP: 'Y' TOGGLES ON AND OFF
      vim.keymap.set("n", "Y", function()
        -- Wake up lazy modules safely if asleep
        require("lazy").load({ plugins = { "hardtime.nvim", "precognition.nvim" } })

        if is_hard_mode then
          vim.cmd("Hardtime disable")
          vim.cmd("Precognition hide")
          vim.notify("🕊️ Training tools disabled. Easy mode restored.", vim.log.levels.INFO)
        else
          vim.cmd("Hardtime enable")
          vim.cmd("Precognition show")
          vim.notify("🏋️ Hard Mode Activated! Focus on your motions.", vim.log.levels.WARN)
        end

        -- Flip the state for the next press
        is_hard_mode = not is_hard_mode
      end, { desc = "Toggle Training Hard Mode" })
    end,
  },
}
