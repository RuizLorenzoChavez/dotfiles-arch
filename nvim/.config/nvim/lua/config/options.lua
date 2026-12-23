local opt = vim.opt

-- Line numbers (both absolute + relative)
opt.number = true

-- Indentation (4 spaces)
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true
opt.smartindent = true

-- System clipboard sync (uses wl-copy / wl-paste on Wayland)
opt.clipboard = "unnamedplus"

-- Sensible defaults
opt.ignorecase = true
opt.smartcase = true
opt.cursorline = true
opt.termguicolors = true
opt.scrolloff = 8
opt.signcolumn = "yes"
opt.undofile = true
opt.splitright = true
opt.splitbelow = true
