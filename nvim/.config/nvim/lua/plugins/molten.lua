return {
    "benlubas/molten-nvim",
    version = "^1.0.0", -- Pin to <2.0.0 to avoid breaking changes
    build = ":UpdateRemotePlugins",
    init = function()
        vim.g.molten_image_provider = "image.nvim"
        vim.g.molten_output_win_max_height = 20
        vim.g.molten_auto_open_output = true
        vim.g.molten_image_location = "both" -- Show in floating window and/or virtual text
    end,
    keys = {
        { "<leader>mi", "<cmd>MoltenInit<CR>",              desc = "Molten: Init kernel" },
        { "<leader>ml", "<cmd>MoltenEvaluateLine<CR>",      desc = "Molten: Run line" },
        { "<leader>mv", ":<C-u>MoltenEvaluateVisual<CR>gv", mode = "v",                         desc = "Molten: Run selection" },
        { "<leader>mc", "<cmd>MoltenReevaluateCell<CR>",    desc = "Molten: Re-run cell" },
        { "<leader>mo", "<cmd>MoltenShowOutput<CR>",        desc = "Molten: Show output" },
        { "<leader>mh", "<cmd>MoltenHideOutput<CR>",        desc = "Molten: Hide output" },
        { "<leader>md", "<cmd>MoltenDelete<CR>",            desc = "Molten: Delete cell output" },
    },
}
