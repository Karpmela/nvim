vim.keymap.set("n",";",":")
vim.keymap.set("v",";",":")

--move selected line up
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
--move selected line down
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")
--select current word and replace all occurenses
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

--cancel search
vim.keymap.set("n", "<Esc><Esc>",":noh<Return>")

--buffer switch
vim.keymap.set("n","<Leader><Leader>","<c-^>")

--highlights text currently copied
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlights text when yanking",
  group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

