
local map = vim.keymap.set
local bufnr = vim.api.nvim_get_current_buf()
map("n", "<leader>a", function ()
  vim.cmd.RustLsp("codeAction")
end, {buffer = bufnr, silent = true})
map("n", "K", function ()
  vim.cmd.RustLsp({
    'hover',
    'actions',
  })
end, {silent = true, buffer = bufnr})
