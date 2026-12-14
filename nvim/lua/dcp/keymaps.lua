-- Mapping definitions are defined here.  Here are some rules I have tried to
-- follow as much as possible.
--
-- * Use Leader key as a prefix for mappings as much as possible.
--
-- * Only use the LocalLeader key as a prefix for mappings that are defined as
-- local to a buffer, which should always be based on filetype and be setup in
-- ftplugin files.
--
-- * Avoid shadowing any of Vim's existing functionality.  If possible, extend
-- or supplement what Vim does, rather than replacing it.
--
-- The following are mappings that do not use the Leader key.
--

-- The following maps use the Leader key.
--
-- Let us set the leader keys; backslash happens to be the default but setting
-- it explicitly here.  Setup space as the local leader (rather than shadowing
-- an existing binding such as ',').
--
vim.g.mapleader = "\\"
vim.g.maplocalleader = " "

-- Leader,a series acts on the whole file.
-- ---------------------------------------
-- Leader,ai indents the whole file.
vim.keymap.set("n", "<Leader>ai", "mzgg=G`z")
-- Leader,af formats the whole file.
vim.keymap.set("n", "<Leader>af", "mzgggqG`z")

-- Leader,b pick from the list of open buffers.
vim.keymap.set("n", "<Leader>b", function()
	require("mini.pick").builtin.buffers()
end)

-- Leader,e populates the :edit command to edit a file.
vim.keymap.set("n", "<Leader>e", ":edit **/*")

-- Leader,f pick a file to edit.
vim.keymap.set("n", "<Leader>f", function()
	require("mini.pick").builtin.files()
end)

-- Leader,g search for text using grep, with live results.
vim.keymap.set("n", "<Leader>g", function()
	require("mini.pick").builtin.grep_live()
end)

-- Leader,h pick from the help tags.
vim.keymap.set("n", "<Leader>h", function()
	require("mini.pick").builtin.help()
end)

-- Leader,m run :make.
vim.keymap.set("n", "<Leader>m", "<cmd>make<CR>")

-- Leader,n toggles line number display.
vim.keymap.set("n", "<Leader>n", "<cmd>set number!<CR>")

-- Leader,s toggles spell checking.
vim.keymap.set("n", "<Leader>s", "<cmd>set spell!<CR>")

-- Leader,w toggles soft text wrapping.
vim.keymap.set("n", "<Leader>w", "<cmd>set wrap!<CR>")
