-------------------------------------------------------------------------------
-- author: mathias gumz
--   file: init.lua
-------------------------------------------------------------------------------

vim.cmd("source " .. vim.fn.stdpath("config") .. "/vimrc")

-------------------------------------------------------------------------------
-------------------------------------------------------------------------------

vim.cmd("source " .. vim.fn.stdpath("config") .. "/packs.vim")

-------------------------------------------------------------------------------

local setup = require("util").setup

setup("nvim-web-devicons", {})
setup("gitsigns", {
    signcolumn = true,
    numhl = true,
    --	word_diff = true,
})
setup("neo-tree")
setup("smear_cursor")
setup("aerial")
setup("todo-comments")
setup("trouble")
setup("which-key", {
    preset = "modern",
    win = { border = "rounded" },
    -- triggers = {
    --     { "<leader>", mode = { "n", "v" } },
    -- }
})

-- https://github.com/MeanderingProgrammer/render-markdown.nvim#setup
setup('render-markdown', {
    heading = {
        enabled = false
    }
})

-------------------------------------------------------------------------------
-------------------------------------------------------------------------------

local wo = { border = "rounded" }

vim.keymap.set("n", ",?",
    function() require("which-key").show({ global = false }) end,
    { desc = "show keymaps" })
vim.keymap.set("n", ",p<space>",
    function() Snacks.picker() end,
    { desc = "snack picker" })
vim.keymap.set("n", ",pg",
    function() Snacks.lazygit() end,
    { desc = "open lazygit" })
vim.keymap.set("n", ",pfm",
    function() Snacks.terminal("fzf-make", { auto_close = false, win = wo } ) end,
    { desc = "trigger fzf-make" })
vim.keymap.set("n", ",pmc",
    function() Snacks.terminal("mc . .", { win = wo } ) end,
    { desc = "open mc" })
vim.keymap.set("n", ",pk9",
    function() Snacks.terminal("k9s", { win = wo } ) end,
    { desc = "open k9s" })
vim.keymap.set("n", ",pt",
    function() Snacks.terminal(nil) end,
    { desc = "open terminal" })
vim.keymap.set("n", ",tt",
    function() vim.cmd("Neotree toggle") end,
    { desc = "toggle Neotree"})
vim.keymap.set("n", ",ta",
    function() vim.cmd("AerialToggle") end,
    { desc = "toggle Arial"})
vim.keymap.set("n", ",tu",
    function() vim.cmd("UndotreeToggle") end,
    { desc = "toggle UndoTree"})

