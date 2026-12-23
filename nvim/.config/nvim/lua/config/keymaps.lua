local map = vim.keymap.set
local opts = { noremap = true, silent = true }
local nav_modes = { "n", "x", "o" }

-- 1. Core Colemak navigation (hnei)
map(nav_modes, "h", "h", opts) -- Left
map(nav_modes, "n", "j", opts) -- Down
map(nav_modes, "e", "k", opts) -- Up
map(nav_modes, "i", "l", opts) -- Right

-- 2. Right-hand line & vertical jumps (Option 2)
map(nav_modes, "H", "^", opts)  -- Start of line (first non-blank char)
map(nav_modes, "I", "$", opts)  -- End of line
map(nav_modes, "N", "5j", opts) -- Jump 5 lines down
map(nav_modes, "E", "5k", opts) -- Jump 5 lines up

-- 3. Right-hand word navigation (keeping 'y' as Yank!)
map(nav_modes, "j", "b", opts)   -- Start of previous word
map(nav_modes, "l", "w", opts)   -- Start of next word
map(nav_modes, "J", "e", opts)   -- End of word
map(nav_modes, "L", "E", opts)   -- End of WORD
map(nav_modes, "gj", "ge", opts) -- End of previous word
map(nav_modes, "gJ", "gE", opts) -- End of previous WORD

-- 4. Displaced core commands
map(nav_modes, "k", "i", opts) -- Insert
map(nav_modes, "K", "I", opts) -- Insert at start of line
map(nav_modes, "m", "n", opts) -- Next search result
map(nav_modes, "M", "N", opts) -- Previous search result
map("n", "<leader>m", "m", { desc = "Set mark" })
map("n", "<leader>j", "J", { desc = "Join lines" })

-- 5. Window navigation matching hnei (Ctrl + h/n/e/i)
map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-n>", "<C-w>j", { desc = "Move to lower window" })
map("n", "<C-e>", "<C-w>k", { desc = "Move to upper window" })
map("n", "<C-i>", "<C-w>l", { desc = "Move to right window" })

-- 6. Centered scrolling & clear search highlight
map("n", "<C-d>", "<C-d>zz", opts)
map("n", "<C-u>", "<C-u>zz", opts)
map("n", "<Esc>", "<cmd>nohlsearch<CR>", opts)

-- 7. Visual mode quality-of-life
map("x", "<", "<gv", opts)  -- Stay in visual mode when unindenting
map("x", ">", ">gv", opts)  -- Stay in visual mode when indenting
map("x", "p", '"_dP', opts) -- Paste over selection without losing clipboard

-- 8. Insert mode quick exit
map("i", "tn", "<Esc>", opts) -- Press 'tn' quickly to return to Normal mode from Insert mode
map("x", "tn", "<Esc>", opts) -- Press 'tn' quickly to return to Normal mode from Visual mode

-- Buffer navigation (acts like browser/editor tabs)
map("n", "]b", "<cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "[b", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Close current buffer" })
