-- Neo-tree
vim.keymap.set("n", "<leader>e", "<CMD>Neotree toggle reveal<CR>")

-- Diagnostics
vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Open diagnostics window" })
vim.keymap.set("n", "<leader>td", function()
    vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = "Toggle diagnostics" })

local fzf = require("fzf-lua")

vim.keymap.set("n", "<leader>ff", fzf.files, { desc = "Fzf files" })
vim.keymap.set("n", "<leader>fg", fzf.live_grep, { desc = "Fzf live grep" })
vim.keymap.set("n", "<leader>fb", fzf.buffers, { desc = "Fzf buffers" })
vim.keymap.set("n", "<leader>fh", fzf.helptags, { desc = "Fzf help tags" })
vim.keymap.set("n", "<leader>fo", fzf.oldfiles, { desc = "Fzf old files" })
vim.keymap.set("n", "<leader>fc", fzf.grep_cword, { desc = "Fzf search word under cursor" })
vim.keymap.set("v", "<leader>fc", fzf.grep_visual, { desc = "Fzf search selection" })
vim.keymap.set("n", "<leader>fs", fzf.blines, { desc = "Fzf current buffer lines" })
vim.keymap.set("n", "<leader>fr", fzf.resume, { desc = "Fzf resume last picker" })
vim.keymap.set("n", "<leader>fk", fzf.keymaps, { desc = "Fzf keymaps" })
vim.keymap.set("n", "<leader>fd", fzf.diagnostics_document, { desc = "Fzf document diagnostics" })
vim.keymap.set("n", "<leader>fD", fzf.diagnostics_workspace, { desc = "Fzf workspace diagnostics" })
vim.keymap.set("n", "<leader>fq", fzf.quickfix, { desc = "Fzf quickfix list" })
vim.keymap.set("n", "<leader>f:", fzf.command_history, { desc = "Fzf command history" })
vim.keymap.set("n", "<leader>fG", fzf.git_status, { desc = "Fzf git status" })
vim.keymap.set("n", "<leader>?", function()
    fzf.grep({
        search = "",
        search_paths = { vim.fn.stdpath("config") .. "/shortcuts.txt" },
        prompt = "Shortcuts> ",
    })
end, { desc = "Fzf search shortcuts.txt" })

-- trigger InsertLeave events
vim.keymap.set("i", "<C-c>", "<Esc>")
