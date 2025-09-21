-- https://github.com/nvim-treesitter/nvim-treesitter
local dp = vim.fn.stdpath("data") .. "/treesitter"
vim.opt.runtimepath:prepend(dp)

require("nvim-treesitter.configs").setup({
    parser_install_dir = dp,
    ensure_installed = {
        "awk",
        "bash",
        "c",
        "csv",
        -- "cpp",
        "dockerfile",
        -- "erlang",
        -- "elixir",
        "go",
        "gomod",
        "gotmpl",
        "git_config",
        "gitcommit",
        "gitignore",
        "json",
        "lua",
        "make",
        "markdown", "markdown_inline",
        "muttrc",
        -- "powershell",
        "python",
        "regex",
        -- "rust",
        "ssh_config",
        -- "swift",
        "tsv",
        "tmux",
        -- "typst",
        "vim",
        "yaml",
    },
    highlight = { enable = true, },
    textobjects = { select = { enable = true, }, },
})

-- https://github.com/nvim-treesitter/nvim-treesitter/tree/main?tab=readme-ov-file#adding-parsers
-- NOTE: `:TSInstall mail` does not work as of 2025-06-01
require("nvim-treesitter.parsers").mail = {
    install_info = {
        -- path = "~/oss-land/3rd/tree-sitter-mail",
        url = "https://github.com/stevenxxiu/tree-sitter-mail.git",
        branch = "master",
    }
}

require("treesitter-context").setup({
    enable = true,            -- Enable this plugin (Can be enabled/disabled later via commands)
    multiwindow = false,      -- Enable multiwindow support.
    max_lines = 0,            -- How many lines the window should span. Values <= 0 mean no limit.
    min_window_height = 0,    -- Minimum editor window height to enable context. Values <= 0 mean no limit.
    line_numbers = true,
    multiline_threshold = 20, -- Maximum number of lines to show for a single context
    trim_scope = "outer",     -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
    mode = "cursor",          -- Line used to calculate context. Choices: 'cursor', 'topline'
    -- Separator between context and content. Should be a single character string, like '-'.
    -- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
    separator = nil,
    zindex = 20,     -- The Z-index of the context window
    on_attach = nil, -- (fun(buf: integer): boolean) return false to disable attaching
})

