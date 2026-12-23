return {
  "ibhagwan/fzf-lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  keys = {
    { "<leader>ff", "<cmd>FzfLua files<CR>", desc = "Find files" },
    { "<leader>fg", "<cmd>FzfLua live_grep<CR>", desc = "Live grep (search text)" },
    { "<leader>fb", "<cmd>FzfLua buffers<CR>", desc = "Find open buffers" },
    { "<leader>fh", "<cmd>FzfLua help_tags<CR>", desc = "Search Neovim help" },
  },
  config = function()
    require("fzf-lua").setup({
      winopts = {
        height = 0.85,
        width = 0.85,
        border = "rounded",
      },
    })
  end,
}
