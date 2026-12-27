-- Rex config, migrated from tmux (~/.tmux.conf) and iTerm2 (Default profile key map).

-- tmux (prefix ctrl+a)
rex.bind("ctrl+a>r", "client.config.reload")                           -- ~/.tmux.conf:1
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })          -- ~/.tmux.conf:13
rex.bind("ctrl+a>c", "client.tab.new")                                  -- ~/.tmux.conf:27
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })      -- ~/.tmux.conf:33
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })              -- ~/.tmux.conf:34
rex.bind("ctrl+a>n", "client.tab.next")
rex.bind("ctrl+a>p", "client.tab.previous")
rex.bind("ctrl+a>,", "client.tab.rename")
rex.bind("ctrl+a>[", "pane.copy_mode.enter")
rex.bind("ctrl+a>alt+8", "pane.copy_mode.enter")                        -- [ on a Norwegian keyboard


-- iTerm2 Default profile: hex codes of one key
rex.bind("ctrl+2", "pane.send_key", { key = "ctrl+shift+2" })  -- 0x32-0x40000 -> 0x00
rex.bind("ctrl+3", "pane.send_key", { key = "esc" })           -- 0x33-0x40000 -> 0x1b
rex.bind("ctrl+4", "pane.send_key", { key = "ctrl+\\" })       -- 0x34-0x40000 -> 0x1c
rex.bind("ctrl+5", "pane.send_key", { key = "ctrl+]" })        -- 0x35-0x40000 -> 0x1d
rex.bind("ctrl+6", "pane.send_key", { key = "ctrl+shift+6" })  -- 0x36-0x40000 -> 0x1e
rex.bind("ctrl+7", "pane.send_key", { key = "ctrl+shift+-" })  -- 0x37-0x40000 -> 0x1f
rex.bind("ctrl+8", "pane.send_key", { key = "backspace" })     -- 0x38-0x40000 -> 0x7f
rex.bind("ctrl+-", "pane.send_key", { key = "ctrl+shift+-" })  -- 0x2d-0x40000 -> 0x1f

-- session restore
rex.set("resume.trust.claude.dir", "~/git")
rex.set("resume.trust.claude.flags.--dangerously-skip-permissions", false)
rex.set("resume.trust.nvim.dir", "~/git")
rex.set("resume.trust.nvim", {
    command = { "nvim", "-S", rex.match.under("~/.local/state/nvim/sessions") }
})
