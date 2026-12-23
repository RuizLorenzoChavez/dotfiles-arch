return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
        delay = 300, -- Wait 300ms before showing the popup
        win = {
            border = "rounded",
        },
        spec = {
            { "<leader>f", group = "Find (fzf-lua)" },
            { "<leader>g", group = "Git" },
            { "<leader>c", group = "Code / Format" },
            { "<leader>m", group = "Molten (Notebooks)" },
            { "<leader>d", group = "Database / Diagnostics" },
        },
    },
}
