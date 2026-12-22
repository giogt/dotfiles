-- [[ Motions config ]]

-- Remap H and L to beginning and end of line for normal, visual and operator-pending modes
vim.keymap.set({ "n", "v", "o" }, "H", "^")
vim.keymap.set({ "n", "v", "o" }, "L", "$")

-- Preserve original H and L functionality with gh and gl
vim.keymap.set({ "n", "v", "o" }, "gh", "H")
vim.keymap.set({ "n", "v", "o" }, "gl", "L")
