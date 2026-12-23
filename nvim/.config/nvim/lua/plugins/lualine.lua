return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
        local c = {
            bg      = "#0C0C0C",
            bg_alt  = "#1C1C1C",
            bg_hl   = "#262626",
            fg      = "#CCCCCC",
            muted   = "#767676",
            red     = "#E74856",
            green   = "#16C60C",
            yellow  = "#F9F1A5",
            blue    = "#3B78FF",
            magenta = "#B4009E",
            cyan    = "#61D6D6",
        }

        local campbell_bubbly = {
            normal = {
                a = { fg = c.bg, bg = c.blue, gui = "bold" },
                b = { fg = c.bg, bg = c.cyan },
                c = { fg = c.fg, bg = c.bg },
            },
            insert = {
                a = { fg = c.bg, bg = c.green, gui = "bold" },
            },
            visual = {
                a = { fg = c.bg, bg = c.magenta, gui = "bold" },
            },
            replace = {
                a = { fg = c.bg, bg = c.red, gui = "bold" },
            },
            command = {
                a = { fg = c.bg, bg = c.yellow, gui = "bold" },
            },
            inactive = {
                a = { fg = c.muted, bg = c.bg_alt },
                b = { fg = c.muted, bg = c.bg_alt },
                c = { fg = c.muted, bg = c.bg },
            },
        }

        local pill = { left = "", right = "" }

        -- Invisible spacer pill for clean gaps between bubbles
        local gap = {
            function() return " " end,
            color = { bg = c.bg },
            padding = 0,
        }

        local function python_venv()
            if vim.bo.filetype ~= "python" then
                return ""
            end
            local venv = os.getenv("VIRTUAL_ENV")
            if venv and venv ~= "" then
                return " " .. vim.fn.fnamemodify(venv, ":t")
            end
            return ""
        end

        require("lualine").setup({
            options = {
                theme = campbell_bubbly,
                component_separators = "",
                section_separators = "",
                globalstatus = true,
            },
            tabline = {
                lualine_a = {
                    {
                        "buffers",
                        show_filename_only = true,
                        mode = 0,
                        separator = pill,
                        buffers_color = {
                            active = { fg = c.bg, bg = c.green, gui = "bold" },
                            inactive = { fg = c.fg, bg = c.bg_hl },
                        },
                        padding = { left = 1, right = 1 },
                    },
                },
                lualine_z = {
                    {
                        "tabs",
                        separator = pill,
                        tabs_color = {
                            active = { fg = c.bg, bg = c.blue, gui = "bold" },
                            inactive = { fg = c.fg, bg = c.bg_hl },
                        },
                        padding = { left = 1, right = 1 },
                    },
                },
            },
            sections = {
                lualine_a = {
                    { "mode", separator = pill, padding = { left = 1, right = 1 } },
                },
                lualine_b = {
                    gap,
                    {
                        "filename",
                        path = 1,
                        color = { fg = c.fg, bg = c.bg_hl },
                        separator = pill,
                        padding = { left = 1, right = 1 },
                    },
                    gap,
                    {
                        "branch",
                        icon = "",
                        color = { fg = c.bg, bg = c.magenta, gui = "bold" },
                        separator = pill,
                        padding = { left = 1, right = 1 },
                    },
                    gap,
                    {
                        "diff",
                        color = { fg = c.fg, bg = c.bg_alt },
                        separator = pill,
                        padding = { left = 1, right = 1 },
                    },
                },
                lualine_c = {
                    gap,
                    {
                        "diagnostics",
                        color = { fg = c.fg, bg = c.bg_alt },
                        separator = pill,
                        padding = { left = 1, right = 1 },
                    },
                },
                lualine_x = {
                    {
                        "selectioncount",
                        color = { fg = c.bg, bg = c.yellow, gui = "bold" },
                        separator = pill,
                        padding = { left = 1, right = 1 },
                    },
                    gap,
                    {
                        python_venv,
                        color = { fg = c.bg, bg = c.green, gui = "bold" },
                        separator = pill,
                        padding = { left = 1, right = 1 },
                    },
                    gap,
                    {
                        "lsp_status",
                        color = { fg = c.fg, bg = c.bg_hl },
                        separator = pill,
                        padding = { left = 1, right = 1 },
                    },
                    gap,
                    {
                        "filetype",
                        color = { fg = c.bg, bg = c.cyan, gui = "bold" },
                        separator = pill,
                        padding = { left = 1, right = 1 },
                    },
                    gap,
                },
                lualine_y = {
                    {
                        "progress",
                        color = { fg = c.fg, bg = c.bg_hl },
                        separator = pill,
                        padding = { left = 1, right = 1 },
                    },
                },
                lualine_z = {
                    gap,
                    {
                        "location",
                        color = { fg = c.bg, bg = c.blue, gui = "bold" },
                        separator = pill,
                        padding = { left = 1, right = 1 },
                    },
                },
            },
            extensions = { "neo-tree", "lazy", "quickfix" },
        })
    end,
}
