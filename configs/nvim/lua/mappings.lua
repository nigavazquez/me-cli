require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- Navegar entre splits (sin necesitar <C-w>)
map("n", "<C-h>", "<C-w>h", { desc = "Ventana izquierda" })
map("n", "<C-l>", "<C-w>l", { desc = "Ventana derecha" })
map("n", "<C-j>", "<C-w>j", { desc = "Ventana abajo" })
map("n", "<C-k>", "<C-w>k", { desc = "Ventana arriba" })

-- Navegar entre buffers (tabs)
map("n", "<A-l>", "<cmd>bnext<cr>",     { desc = "Buffer siguiente" })
map("n", "<A-h>", "<cmd>bprevious<cr>", { desc = "Buffer anterior" })
map("n", "<A-w>", "<cmd>bd<cr>",        { desc = "Cerrar buffer" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
