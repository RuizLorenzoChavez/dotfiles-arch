return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons",
    "MunifTanjim/nui.nvim",
  },
  keys = {
    { "<leader>e", "<cmd>Neotree toggle<CR>", desc = "Toggle Neo-tree sidebar" },
  },
  opts = {
    filesystem = {
      hijack_netrw_behavior = "disabled", -- Let Yazi handle `nvim .`
      filtered_items = {
        visible = true,
        hide_dotfiles = false,
        hide_gitignored = false,
      },
    },
    window = {
      width = 32,
      position = "right",
      mappings = {
        -- Optional Colemak comfort inside Neo-tree
        ["h"] = "close_node",
        ["n"] = "noop",
        ["e"] = "noop",
        ["i"] = "open",
      },
    },
  },
}
