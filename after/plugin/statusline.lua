-- https://github.com/nvim-lualine/lualine.nvim

require("lualine").setup({
    options = {
        section_separators = { left = '', right = ''},
    },
    sections = {
        lualine_c = { { "filename", path = 4, }, },
        lualine_x = { "encoding", "fileformat", "filetype", "lsp_status" },
    },
    extensions = {
        'neo-tree', 'aerial', 'fugitive', 'trouble'
    },
})

