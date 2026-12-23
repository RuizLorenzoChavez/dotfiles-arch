return {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {
        check_ts = true, -- Uses Treesitter so it won't add pairs inside comments/strings
    },
}
