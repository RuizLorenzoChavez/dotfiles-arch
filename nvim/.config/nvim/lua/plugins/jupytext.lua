return {
  "GCBallesteros/jupytext.nvim",
  lazy = false, -- Keep false so .ipynb files never open as raw JSON
  config = function()
    require("jupytext").setup({
      style = "hydrogen", -- Uses clean # %% cell markers
      output_extension = "auto",
      force_ft = nil,
    })
  end,
}
