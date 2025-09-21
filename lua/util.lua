local M = {}

function M.load(name, version)
    if (version ~= nil) and (vim.fn.has(version) == 0) then
        return
    end
    local c = "packadd! " .. name
    --   print(name, version, c)
    vim.cmd(c)
end

function M.setup(name, opts)
    local ok, pack = pcall(require, name)
    if ok then
        pack.setup(opts)
    end
end

-- wip/playground: try to load packs automatically
local function autoload_packs()

    local pack_glob = vim.fn.stdpath('config') .. '/pack/nvim/*/*'
    local pack_dirs = vim.fn.glob(pack_glob, false, true)

    print(pack_glob)

    for _, entry in ipairs(pack_dirs) do
        if vim.fn.isdirectory(entry) == 1 then
            print(vim.fn.fnamemodify(entry, ':t'))  -- just the folder name
        end
    end
end

return M
