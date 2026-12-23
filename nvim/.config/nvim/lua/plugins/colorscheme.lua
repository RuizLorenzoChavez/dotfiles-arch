return {
  {
    "campbell",
    dir = vim.fn.stdpath("config"), -- Local virtual plugin (no download needed)
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd("hi clear")
      if vim.fn.exists("syntax_on") then
        vim.cmd("syntax reset")
      end

      vim.g.colors_name = "campbell"
      local set = vim.api.nvim_set_hl

      -- Core Campbell (Gogh) palette
      local c = {
        bg       = "#0C0C0C",
        bg_alt   = "#1C1C1C",
        bg_hl    = "#262626",
        fg       = "#CCCCCC",
        fg_bright= "#F2F2F2",
        muted    = "#767676",
        red      = "#C50F1F",
        bred     = "#E74856",
        green    = "#13A10E",
        bgreen   = "#16C60C",
        yellow   = "#C19C00",
        byellow  = "#F9F1A5",
        blue     = "#0037DA",
        bblue    = "#3B78FF",
        magenta  = "#881798",
        bmagenta = "#B4009E",
        cyan     = "#3A96DD",
        bcyan    = "#61D6D6",
      }

      -- Editor UI
      set(0, "Normal",       { fg = c.fg, bg = c.bg })
      set(0, "NormalFloat",  { fg = c.fg, bg = c.bg_alt })
      set(0, "FloatBorder",  { fg = c.bblue, bg = c.bg_alt })
      set(0, "CursorLine",   { bg = c.bg_hl })
      set(0, "CursorLineNr", { fg = c.byellow, bold = true })
      set(0, "LineNr",       { fg = c.muted })
      set(0, "SignColumn",   { bg = c.bg })
      set(0, "Visual",       { bg = "#2B3A4A" })
      set(0, "Search",       { fg = c.bg, bg = c.byellow })
      set(0, "IncSearch",    { fg = c.bg, bg = c.bcyan })
      set(0, "StatusLine",   { fg = c.fg_bright, bg = c.bg_alt })
      set(0, "StatusLineNC", { fg = c.muted, bg = c.bg_alt })
      set(0, "WinSeparator", { fg = c.bg_hl })
      set(0, "Pmenu",        { fg = c.fg, bg = c.bg_alt })
      set(0, "PmenuSel",     { fg = c.bg, bg = c.bblue, bold = true })

      -- Syntax
      set(0, "Comment",      { fg = c.muted, italic = true })
      set(0, "Constant",     { fg = c.bcyan })
      set(0, "String",       { fg = c.bgreen })
      set(0, "Character",    { fg = c.bgreen })
      set(0, "Number",       { fg = c.byellow })
      set(0, "Boolean",      { fg = c.byellow })
      set(0, "Identifier",   { fg = c.fg_bright })
      set(0, "Function",     { fg = c.bblue })
      set(0, "Statement",    { fg = c.bred })
      set(0, "Keyword",      { fg = c.bred })
      set(0, "Operator",     { fg = c.fg })
      set(0, "Type",         { fg = c.bcyan })
      set(0, "Special",      { fg = c.bmagenta })
      set(0, "PreProc",      { fg = c.yellow })
      set(0, "Error",        { fg = c.fg_bright, bg = c.red })
      set(0, "Todo",         { fg = c.bg, bg = c.byellow, bold = true })

      -- Diagnostics
      set(0, "DiagnosticError", { fg = c.bred })
      set(0, "DiagnosticWarn",  { fg = c.byellow })
      set(0, "DiagnosticInfo",  { fg = c.bcyan })
      set(0, "DiagnosticHint",  { fg = c.bblue })
    end,
  },
}
