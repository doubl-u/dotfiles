return {
  "nvim-mini/mini.surround",
  event = "VeryLazy",
  opts = {
    mappings = {
      add = [[\a]], -- Add surrounding (Normal and Visual modes)
      delete = [[\d]], -- Delete surrounding
      replace = [[\\]], -- Replace surrounding
      find = "",
      find_left = "",
      highlight = "",
      update_n_lines = "",
    },
  },
}
