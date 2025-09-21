
local lsp_config = {
    -- https://stackoverflow.com/questions/59263015/cmake-how-to-change-compile-commands-json-output-location
    clangd = {
        enable = true,
        config = {
            cmd = { "clangd", "--background-index", "--clang-tidy", "--log=verbose", "--query-driver=/usr/bin/clang" },
            init_options = {
                compilationDatabasePath = './build/'
                -- fallbackFlags = { '-std=c++17' },
            },
        },
    },
    golangci_lint_ls = {
        enable = true,
    },
    gopls = {
        enable = true,
        config = {
            settings = {
                gopls = {
                    analyses = {
                        unusedparams = true,
                        composites = false,
                    },
                    -- staticcheck = true,
                },
            },
        },
    },
    harper_ls = { enable = false, config = {} },
    lua_ls = { enable = true, config = {} }, -- see .luarc.json
    marksman = { enable = true, config = {} },
    powershell_es = {
        enable = false,
        config = {
            bundle_path = "/Users/mg/.cache/powershell/pses/PowerShellEditorServices",
            cmd = {
                "pwsh",
                    "-NoLogo",
                    "-NoProfile",
                    "-Command", "~/.cache/powershell/pses/PowerShellEditorServices/Start-EditorServices.ps1",
                    "-SessionDetailsPath", "~/.cache/powershell/ps-ls-session.json",
            },
        },
    },
    rust_analyzer = {
        enable = true,
        config = { settings = { ["rust-analyzer"] = { diagnostics = { enable = false } } } },
    },
    helm_ls = {
        enable = true,
        config = { settings = { ["helm-ls"] = { yamlls = { path = "yaml-language-server" } } } },
    },
    ruff = {
        enable = true,
        config = {
            init_options = {
                configuration = {},
                settings = { lineLength = 80, showSyntaxErrors = true },
            },
        },
    },
    yamlls = { enable = true, config = {} },
}

for n, l in pairs(lsp_config) do
    if l["config"] ~= nil and vim["lsp"] and vim.lsp["config"] then
        vim.lsp.config(n, l.config)
        if (l.enable == true) then vim.lsp.enable(n) end
    end
end

