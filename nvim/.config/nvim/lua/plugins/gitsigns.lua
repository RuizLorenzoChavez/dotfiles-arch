return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    signs = {
      add          = { text = "│" },
      change       = { text = "│" },
      delete       = { text = "_" },
      topdelete    = { text = "‾" },
      changedelete = { text = "~" },
    },
    current_line_blame = true, -- Inline git blame on the current line
    current_line_blame_opts = {
      virt_text = true,
      virt_text_pos = "eol",
      delay = 400,
    },
  },
}
