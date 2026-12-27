-- Rex config, migrated from tmux (~/.tmux.conf) and iTerm2 (Default profile key map).

-- tmux (prefix ctrl+a)
rex.bind("ctrl+a>r", "client.config.reload")
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })
rex.bind("ctrl+a>n", "client.tab.next")
rex.bind("ctrl+a>p", "client.tab.previous")
rex.bind("ctrl+a>,", "client.tab.rename")
rex.bind("ctrl+a>[", "pane.copy_mode.enter")
rex.bind("ctrl+a>alt+8", "pane.copy_mode.enter")

-- iTerm2 Default profile: hex codes of one key
rex.bind("ctrl+2", "pane.send_key", { key = "ctrl+shift+2" })
rex.bind("ctrl+3", "pane.send_key", { key = "esc" })
rex.bind("ctrl+4", "pane.send_key", { key = "ctrl+\\" })
rex.bind("ctrl+5", "pane.send_key", { key = "ctrl+]" })
rex.bind("ctrl+6", "pane.send_key", { key = "ctrl+shift+6" })
rex.bind("ctrl+7", "pane.send_key", { key = "ctrl+shift+-" })
rex.bind("ctrl+8", "pane.send_key", { key = "backspace" })
rex.bind("ctrl+-", "pane.send_key", { key = "ctrl+shift+-" })

-- session restore
rex.set("resume.trust.claude.dir", "~/git")
rex.set("resume.trust.claude.flags.--dangerously-skip-permissions", false)
rex.set("resume.trust.nvim.dir", "~/git")
rex.set("resume.trust.nvim", {
  command = { "nvim", "-S", rex.match.under("~/.local/state/nvim/sessions") },
})
