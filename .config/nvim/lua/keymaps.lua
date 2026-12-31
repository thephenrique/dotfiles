--
-- Noted, so I do not forget, I do not use it very often.
--
-- Neovim Fold ---
-- za ::: zo ::: zc
-- zM ::: zR
-- [z ::: ]z
--
-- Neovim Completion ---
-- <C-x><C-o>
--
-- Some useful Unix and Emacs keybindings for the terminal (zsh) ---
-- For `Arrows: <C-f> ::: <C-b> ::: <C-p> ::: <C-n>`, `Home: <C-a>`, `End: <C-e>`, `Page Up` and `Page Down` I do the remapping at the keyboard level (keyd).
--
-- <C-w> ::: <M-d> ::: deletes (and saves to the kill ring) the `previous` and `next` word, respectively.
-- <C-u> ::: <C-k> ::: deletes (and saves to the kill ring) everything from the cursor `to the beginning of the line` and `to the end of the line`, respectively.
-- <C-y> ::: pastes text from the kill ring.
-- <C-j> ::: newline (equivalent to <Enter>).
-- <C-/> ::: undo.
-- <C-x><C-f> ::: moves the cursor forward to a specified character.
-- <C-x><C-e> ::: opens the current line in $EDITOR.
--

-- Leader key.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Normal Mode in Terminal Mode.
vim.keymap.set("t", "<Esc><Esc>", "<c-\\><c-n>")

-- Clear highlight.
vim.keymap.set("n", "<leader>l", function()
	vim.cmd.noh()
	vim.cmd.redraw()
end)

-- Move selected line up/down.
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")

-- Alternate between current and previous buffer (6 is too far from CTRL).
vim.keymap.set("n", "<C-p>", "<C-6>")

-- Up/Down in the Quickfix.
-- :copen ::: Open Quickfix.
vim.keymap.set("n", "<M-k>", "<CMD>cprev<CR>zz")
vim.keymap.set("n", "<M-j>", "<CMD>cnext<CR>zz")

-- Move between splits.
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<C-l>", "<C-w>l")

-- Neovim multicursor - Clear multicursors.
--
-- Q ::: add or remove a cursor.
--       combine with Visual Mode to add a cursor to each selected line.
--
-- q= ::: sync all cursors with the main cursor.
--
-- <leader>Q ::: clear all cursors.
-- gQ ::: restore all cursors.
--
-- zqn ::: add a cursor to each highlighted match.
--         combine with Visual Mode to limit it to the selected area.
--
-- zq* ::: add a cursor to each match of the word under the main cursor.
--
-- [C ::: move the main cursor to the previous cursor.
-- ]C ::: move the main cursor to the next cursor.
--
--
vim.keymap.set("n", "<leader>Q", function()
	local multicursor = vim.api.nvim_create_namespace("nvim.multicursor")
	if #vim.api.nvim_buf_get_extmarks(0, multicursor, 0, -1, { limit = 1 }) > 0 then
		vim.api.nvim_buf_clear_namespace(0, multicursor, 0, -1)
	end
end)

-- Resize vertical splits.
vim.keymap.set("n", "<M-Right>", "5<C-w>>")
vim.keymap.set("n", "<M-Left>", "5<C-w><")
-- Resize horizontal splits.
vim.keymap.set("n", "<M-Up>", "5<C-w>+")
vim.keymap.set("n", "<M-Down>", "5<C-w>-")

-- Move between tabs.
-- :tabnew ::: Create a new tab.
-- :tabclose ::: Close the current tab.
vim.keymap.set("n", "<Right>", "gt")
vim.keymap.set("n", "<Left>", "gT")

-- Code Actions.
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action)
-- Code Rename.
vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename)

-- Diagnostic Hover.
vim.keymap.set("n", "K", function()
	vim.lsp.buf.hover({
		border = "bold",
	})
end)
-- Open Diagnostic.
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float)
-- Next Diagnostic.
vim.keymap.set("n", "<leader>j", function()
	vim.diagnostic.jump({ count = 1 })
end)
-- Prev Diagnostic.
vim.keymap.set("n", "<leader>k", function()
	vim.diagnostic.jump({ count = -1 })
end)
