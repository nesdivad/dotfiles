-- report 'nvim -S <file>' after session is saved
-- used by programs implementing the OSC 7577 Program Resume Protocol, including 'rex'

local token = vim.env.OSC7577_TOKEN
vim.env.OSC7577_TOKEN = nil

local function session_file()
    local file = vim.v.this_session
    if file == "" then
        local dir = vim.fn.stdpath("state") .. "/sessions"
        vim.fn.mkdir(dir, "p")
        file = ("%s/%d-%d.vim"):format(dir, os.time(), vim.uv.os_getpid())
    end
    return file
end

vim.api.nvim_create_autocmd("SessionWritePost", {
    callback = function()
        if not token then return end
        local argv = { "nvim", "-S", vim.v.this_session }
        for i, arg in ipairs(argv) do argv[i] = vim.base64.encode(arg) end

        -- this process is Nvim's server. The terminal run its parent, the TUI.
        local body = ("pid=%d:time=%d:argv=%s"):format(
            vim.uv.os_getppid(), os.time(), table.concat(argv, ",")
        )
        local mac = vim.fn.sha256(body..":"..token)
        io.stderr:write("\27]7577;", body, ":mac=", mac, "\27\\")
    end,
})

vim.api.nvim_create_autocmd({ "VimEnter", "BufWinEnter", "BufWritePost", "VimLeavePre", "FocusLost" }, {
    nested = true,
    callback = function()
        if not token then return end
        if vim.v.vim_did_enter == 0 or vim.g.SessionLoad then return end
        vim.cmd("mksession! ".. vim.fn.fnameescape(session_file()))
    end,
})
