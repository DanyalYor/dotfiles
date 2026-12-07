local map = vim.keymap.set

-- navigate windows
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })

-- toggle nvimtree explorer
map("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Toggle file explorer" })

-- format
map("n", "<leader>fm", function()
    require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format file" })

-- lsp
map({ "n" }, "<leader>k", function()
    -- signature help needs the cursor inside the call, not on "("
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    if vim.api.nvim_get_current_line():sub(col + 1, col + 1) == "(" then
        vim.api.nvim_win_set_cursor(0, { row, col + 1 })
    end
    vim.lsp.buf.signature_help()
end, { desc = "Show function signature" })

-- buffer control
map("n", "<Tab>", ":BufferNext<CR>", { desc = "Switch to next tab" })
map("n", "<S-Tab>", ":BufferPrevious<CR>", { desc = "Switch to previous tab" })
map("n", "<leader>x", ":BufferClose<CR>", { desc = "Close current buffer" })

-- markdown preview
map("n", "<leader>mp", ":MarkdownPreview<CR>", { desc = "Preview markdown file" })
