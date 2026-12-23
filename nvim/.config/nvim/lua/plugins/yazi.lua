return {
  "mikavilpas/yazi.nvim",
  event = "VeryLazy",
  keys = {
    { "<leader>y", "<cmd>Yazi<CR>", mode = { "n", "v" }, desc = "Open Yazi at current file" },
    { "<leader>Y", "<cmd>Yazi cwd<CR>", desc = "Open Yazi in project root" },
  },
  opts = {
    open_for_directories = true, -- Replaces netrw when running `nvim .`
    keymaps = {
      show_help = "<f1>",
    },
  },
}
