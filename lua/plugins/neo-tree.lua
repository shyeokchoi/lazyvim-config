return {
  "nvim-neo-tree/neo-tree.nvim",

  opts = {
    window = {
      position = "float",
      popup = {
        size = {
          width = "90%",
          height = "90%",
        },
      },
    },

    popup_border_style = "rounded",

    filesystem = {
      filtered_items = {
        visible = true,
      },

      scan_mode = "deep",
      group_empty_dirs = true,
    },
  },
}
