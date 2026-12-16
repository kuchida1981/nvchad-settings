require "nvchad.mappings"

local map = vim.keymap.set
local nomap = vim.keymap.del

map("i", "jk", "<ESC>")
nomap("i", "<C-h>")

-- telescope-live-grep-args.nvim
map("n", "<leader>fg", "<cmd>Telescope live_grep_args<CR>", { desc = "telescope live grep args" })

-- telescope-frecenry.nvim
map("n", "<leader>fr", "<cmd>Telescope frecency<CR>", { desc = "telescope frecency" })

-- obsidian.nvim (only meaningful inside the vault; :Obsidian lazy-loads the plugin)
map("n", "<leader>on", "<cmd>Obsidian new<CR>", { desc = "obsidian new note" })
map("n", "<leader>oo", "<cmd>Obsidian quick_switch<CR>", { desc = "obsidian quick switch" })
map("n", "<leader>os", "<cmd>Obsidian search<CR>", { desc = "obsidian search" })
map("n", "<leader>ot", "<cmd>Obsidian today<CR>", { desc = "obsidian today's note" })
map("n", "<leader>ob", "<cmd>Obsidian backlinks<CR>", { desc = "obsidian backlinks" })
