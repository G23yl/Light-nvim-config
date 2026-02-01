local keymap = vim.keymap

-- Move the cursor based on physical lines, not the actual lines.
keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true })
keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true })
keymap.set("n", "^", "g^")
keymap.set("n", "0", "g0")

-- Do not include white space characters when using $ in visual mode,
-- see https://vi.stackexchange.com/q/12607/15292
keymap.set("x", "$", "g_")

-- Go to start or end of line easier
keymap.set({ "n", "x" }, "H", "^", { desc = "Start of line" })
keymap.set({ "n", "x" }, "L", "g_", { desc = "End of line" })

-- Continuous visual shifting (does not exit Visual mode), `gv` means
-- to reselect previous visual area, see https://superuser.com/q/310417/736190
keymap.set("x", "<", "<gv")
keymap.set("x", ">", ">gv")

-- Replace visual selection with text in register, but not contaminate the register,
-- see also https://stackoverflow.com/q/10723700/6064933.
keymap.set("x", "p", '"_dp', { desc = "Paste (no yank)" })
keymap.set("n", "x", '"_x', { desc = "Clip (no yank)" })

-- no highlight
keymap.set("n", "<Esc>", "<cmd>nohl<cr>", { desc = "Clear highlight", silent = true })

keymap.set("n", "<C-h>", "<C-w>h", { desc = "Go left" })
keymap.set("n", "<C-j>", "<C-w>j", { desc = "Go down" })
keymap.set("n", "<C-k>", "<C-w>k", { desc = "Go up" })
keymap.set("n", "<C-l>", "<C-w>l", { desc = "Go right" })

keymap.set("n", "n", "nzzzv", { desc = "Next match (centered)" })
keymap.set("n", "N", "Nzzzv", { desc = "Prev match (centered)" })
keymap.set("n", "*", "*zzzv", { desc = "Search word (centered)" })
keymap.set("n", "#", "#zzzv", { desc = "Search word back (centered)" })

keymap.set("n", "[b", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
keymap.set("n", "]b", "<cmd>bnext<cr>", { desc = "Next Buffer" })

keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
