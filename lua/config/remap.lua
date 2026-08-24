-- File Explorer
vim.keymap.set("n", "<leader>e", vim.cmd.Ex, { desc = "File Explorer (Netrw)" })
-- Terminal
vim.keymap.set("n", "<leader>t", vim.cmd.terminal, { desc = "Opens up the terminal" })

-- Move highlighted text (Visual Mode - no leader needed)
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- Paste over selection without replacing clipboard
vim.keymap.set("x", "<leader>p", [["_dP]], { desc = "Paste Over (Keep Register)" })

-- LSP
vim.keymap.set("n", "<leader>lo", "<cmd>lua vim.diagnostic.open_float()<cr>", { desc = "Line Diagnostics" })
vim.keymap.set("n", "<leader>lr", "<cmd>LuauLsp regenerate_sourcemap<cr>", { desc = "Regenerate Sourcemap" })

-- System Clipboard
vim.keymap.set("n", "<leader>Y", [["+Y]], { desc = "Yank Line to Clipboard" })
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank Selection to Clipboard" })

-- Delete to void register
vim.keymap.set({ "n", "v" }, "<leader>d", '"_d', { desc = "Delete to Void Register" })

-- Telescope
local telescope = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", telescope.find_files, { desc = "Find Files" })
vim.keymap.set("n", "<leader>fg", telescope.live_grep, { desc = "Live Grep" })
vim.keymap.set("n", "<leader>fs", telescope.lsp_document_symbols, { desc = "Find symbols" })

-- Debugger (nvim-dap & dapui)
vim.keymap.set("n", "<leader>db", function() require("dap").toggle_breakpoint() end, { desc = "Toggle Breakpoint" })
vim.keymap.set("n", "<leader>dc", function() require("dap").continue() end, { desc = "Continue / Start" })
vim.keymap.set("n", "<leader>di", function() require("dap").step_into() end, { desc = "Step Into" })
vim.keymap.set("n", "<leader>do", function() require("dap").step_over() end, { desc = "Step Over" })
vim.keymap.set("n", "<leader>dt", function() require("dap").step_out() end, { desc = "Step Out" })
vim.keymap.set("n", "<leader>dr", function() require("dap").restart() end, { desc = "Restart Session" })
vim.keymap.set("n", "<leader>dx", function() require("dap").run_to_cursor() end, { desc = "Run to Cursor" })
vim.keymap.set("n", "<leader>de", function() require("dapui").eval(nil, { enter = true }) end, { desc = "Evaluate Variable" })
vim.keymap.set("n", "<leader>du", function() require("dapui").toggle() end, { desc = "Toggle Debugger UI" })

-- Harpoon
local harpoon = require("harpoon")
harpoon:setup()

vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end, { desc = "Add to Harpoon" })
vim.keymap.set("n", "<leader>r", function() harpoon:list():remove() end, { desc = "Remove from Harpoon" })
vim.keymap.set("n", "<leader>c", function() harpoon:list():clear() end, { desc = "Clear Harpoon List" })
vim.keymap.set("n", "<leader>h", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = "Harpoon Menu" })

-- Navigation (No leader)
vim.keymap.set("n", "<C-h>", function() harpoon:list():select(1) end)
vim.keymap.set("n", "<C-j>", function() harpoon:list():select(2) end)
vim.keymap.set("n", "<C-k>", function() harpoon:list():select(3) end)
vim.keymap.set("n", "<C-l>", function() harpoon:list():select(4) end)

vim.keymap.set("n", "<leader><Left>", function() harpoon:list():prev() end, { desc = "Harpoon Previous" })
vim.keymap.set("n", "<leader><Right>", function() harpoon:list():next() end, { desc = "Harpoon Next" })
