local dap = require("dap")

dap.adapters.coreclr = {
    type = "executable",
    command = vim.fn.stdpath("data") .. "/mason/bin/netcoredbg",
    args = { "--interpreter=vscode" },
}
dap.adapters.netcoredbg = dap.adapters.coreclr

-- Per-project overrides live in <cwd>/.nvim-dap.json:
-- { "program": "...", "cwd": "...", "args": [...], "env": {...}, "stopAtEntry": bool }
local function load_project_config()
    local path = vim.fn.getcwd() .. "/.nvim-dap.json"
    if vim.fn.filereadable(path) == 0 then
        return {}
    end
    local ok, parsed = pcall(vim.fn.json_decode, table.concat(vim.fn.readfile(path), "\n"))
    if not ok or type(parsed) ~= "table" then
        vim.notify(".nvim-dap.json is invalid JSON", vim.log.levels.WARN)
        return {}
    end
    return parsed
end

-- Resolve a path relative to the project root unless it's already absolute
local function from_root(path)
    return path:sub(1, 1) == "/" and path or (vim.fn.getcwd() .. "/" .. path)
end

-- Config file → bin/Debug/net*/<project>.dll → prompt
local function resolve_program()
    local cfg = load_project_config()
    local cwd = vim.fn.getcwd()

    if cfg.program then
        local path = from_root(cfg.program)
        if vim.fn.filereadable(path) == 1 then
            return path
        end
        vim.notify(".nvim-dap.json: program not found at " .. path, vim.log.levels.WARN)
    end

    local project = vim.fn.fnamemodify(cwd, ":t")
    local tf_dirs = vim.fn.glob(cwd .. "/bin/Debug/net*", false, true)
    local tf = tf_dirs[1] and vim.fn.fnamemodify(tf_dirs[1], ":t") or "net8.0"
    local dll = cwd .. "/bin/Debug/" .. tf .. "/" .. project .. ".dll"
    if vim.fn.filereadable(dll) == 1 then
        return dll
    end

    return vim.fn.input("Path to dll: ", cwd .. "/bin/Debug/", "file")
end

dap.configurations.cs = {
    {
        type = "coreclr",
        name = "Launch",
        request = "launch",
        program = resolve_program,
        args = function() return load_project_config().args or {} end,
        cwd = function()
            local cfg = load_project_config()
            return cfg.cwd and from_root(cfg.cwd) or vim.fn.getcwd()
        end,
        stopAtEntry = function() return load_project_config().stopAtEntry or false end,
        env = function()
            local env = load_project_config().env
            return vim.tbl_extend("force", { ASPNETCORE_ENVIRONMENT = "Development" },
                type(env) == "table" and env or {})
        end,
    },
    {
        type = "coreclr",
        name = "Attach",
        request = "attach",
        processId = require("dap.utils").pick_process,
    },
}

local map = vim.keymap.set
map("n", "<leader>db", dap.toggle_breakpoint, { desc = "Toggle breakpoint" })
map("n", "<leader>dc", dap.continue, { desc = "Continue / start debugging" })
map("n", "<leader>dt", dap.terminate, { desc = "Terminate debug session" })
map("n", "<leader>dr", dap.repl.toggle, { desc = "Toggle debug REPL" })
map("n", "<leader>dj", dap.step_over, { desc = "Step over" })
map("n", "<leader>dl", dap.step_into, { desc = "Step into" })
