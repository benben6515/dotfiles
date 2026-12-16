-- Rex key bindings.
--
-- Part 1 mirrors herdr-app (~/.config/herdr-app/keys.json): a space is a Rex session,
-- a tab is a tab, a pane is a pane. A key gets no line when Rex's own default already
-- does the same thing on it. The comment on a line is the keys.json line it comes from.
--
-- Part 2 keeps keys from the Herdr TUI (~/.config/herdr/config.toml) and Ghostty
-- (~/.config/ghostty/config) that herdr-app has no key for. Delete part 2 to drop them.

-- Part 1: herdr-app keys

-- Panes: split, close, zoom, move
rex.bind("alt+enter", "pane.split", { direction = "right" })
rex.bind("alt+shift+enter", "pane.split", { direction = "down" })
rex.bind("alt+esc", "pane.close")
rex.bind("shift+cmd+w", "pane.close")
rex.bind("cmd+f", "pane.zoom")
rex.bind("shift+cmd+left", "pane.move", { direction = "left" })
rex.bind("shift+cmd+right", "pane.move", { direction = "right" })
rex.bind("shift+cmd+up", "pane.move", { direction = "up" })
rex.bind("shift+cmd+down", "pane.move", { direction = "down" })

-- Focus panes
rex.bind("ctrl+left", "pane.focus", { direction = "left" })
rex.bind("ctrl+right", "pane.focus", { direction = "right" })
rex.bind("ctrl+up", "pane.focus", { direction = "up" })
rex.bind("ctrl+down", "pane.focus", { direction = "down" })
rex.bind("alt+cmd+left", "pane.focus", { direction = "left" })
rex.bind("alt+cmd+right", "pane.focus", { direction = "right" })
rex.bind("alt+cmd+up", "pane.focus", { direction = "up" })
rex.bind("alt+cmd+down", "pane.focus", { direction = "down" })
rex.bind("ctrl+alt+left", "pane.focus", { direction = "left" })
rex.bind("ctrl+alt+right", "pane.focus", { direction = "right" })
rex.bind("ctrl+alt+up", "pane.focus", { direction = "up" })
rex.bind("ctrl+alt+down", "pane.focus", { direction = "down" })
rex.bind("cmd+left", "pane.focus", { direction = "left" })
rex.bind("cmd+right", "pane.focus", { direction = "right" })
rex.bind("cmd+up", "pane.focus", { direction = "up" })
rex.bind("cmd+down", "pane.focus", { direction = "down" })

-- Tabs
rex.bind("cmd+enter", "client.tab.new")
rex.bind("f2", "client.tab.rename")
rex.bind("alt+left", "client.tab.previous")
rex.bind("alt+right", "client.tab.next")
rex.bind("alt+1", "client.tab.goto", { index = 1 })
rex.bind("alt+2", "client.tab.goto", { index = 2 })
rex.bind("alt+3", "client.tab.goto", { index = 3 })
rex.bind("alt+4", "client.tab.goto", { index = 4 })
rex.bind("alt+5", "client.tab.goto", { index = 5 })
rex.bind("alt+6", "client.tab.goto", { index = 6 })
rex.bind("alt+7", "client.tab.goto", { index = 7 })
rex.bind("alt+8", "client.tab.goto", { index = 8 })
rex.bind("alt+9", "client.tab.goto", { index = 9 })

-- Sessions (herdr-app spaces)
rex.bind("alt+up", "session.previous")
rex.bind("alt+down", "session.next")
rex.bind("alt+cmd+[", "session.previous")
rex.bind("alt+cmd+]", "session.next")
rex.bind("shift+f2", "session.rename")

-- Window
rex.bind("cmd+b", "client.sidebar.toggle")

-- Keys herdr-app turns into other keys before they reach the terminal
rex.bind("alt+shift+left", "pane.send_key", { key = "ctrl+a" })
rex.bind("alt+shift+right", "pane.send_key", { key = "ctrl+e" })
rex.bind("alt+backspace", "pane.send_key", { key = "ctrl+w" })

-- Find: cmd+f is zoom here, as in herdr-app, so find moves with it
rex.bind("ctrl+shift+f", "client.find.open")

-- Part 2: keys from the Herdr TUI and Ghostty that herdr-app has no key for

-- Herdr's prefix was ctrl+space: a binding written prefix+n is the sequence ctrl+space>n.
-- The prefix only starts sequences, so it no longer reaches programs on its own; this sends it through.
rex.bind("ctrl+space>ctrl+space", "pane.send_key", { key = "ctrl+space" })

-- Config
rex.bind("ctrl+space>q", "client.config.reload")

-- Panes
rex.bind("ctrl+space>h", "pane.split", { direction = "down" })
rex.bind("ctrl+space>v", "pane.split", { direction = "right" })
rex.bind("ctrl+space>x", "pane.close")
rex.bind("ctrl+space>z", "pane.zoom")
rex.bind("alt+cmd+j", "pane.zoom")

-- Resize mode (Herdr's resize mode)
rex.mode("resize", { exclusive = true })
rex.bind("resize/enter", "client.mode.exit")
rex.bind("resize/escape", "client.mode.exit")
rex.bind("resize/left", "pane.resize", { direction = "left" })
rex.bind("resize/down", "pane.resize", { direction = "down" })
rex.bind("resize/up", "pane.resize", { direction = "up" })
rex.bind("resize/right", "pane.resize", { direction = "right" })
rex.bind("ctrl+space>ctrl+left", "client.mode.enter", { name = "resize" })
rex.bind("ctrl+space>ctrl+down", "client.mode.enter", { name = "resize" })
rex.bind("ctrl+space>ctrl+up", "client.mode.enter", { name = "resize" })
rex.bind("ctrl+space>ctrl+right", "client.mode.enter", { name = "resize" })

-- Resize panes directly
rex.bind("ctrl+alt+shift+left", "pane.resize", { direction = "left" })
rex.bind("ctrl+alt+shift+down", "pane.resize", { direction = "down" })
rex.bind("ctrl+alt+shift+up", "pane.resize", { direction = "up" })
rex.bind("ctrl+alt+shift+right", "pane.resize", { direction = "right" })

rex.bind("ctrl+space>shift+o", "pane.rename")

-- Tabs
rex.bind("ctrl+space>c", "client.tab.new")
rex.bind("ctrl+space>r", "client.tab.rename")
rex.bind("ctrl+space>k", "client.tab.close")
rex.bind("ctrl+space>1", "client.tab.goto", { index = 1 })
rex.bind("ctrl+space>2", "client.tab.goto", { index = 2 })
rex.bind("ctrl+space>3", "client.tab.goto", { index = 3 })
rex.bind("ctrl+space>4", "client.tab.goto", { index = 4 })
rex.bind("ctrl+space>5", "client.tab.goto", { index = 5 })
rex.bind("ctrl+space>6", "client.tab.goto", { index = 6 })
rex.bind("ctrl+space>7", "client.tab.goto", { index = 7 })
rex.bind("ctrl+space>8", "client.tab.goto", { index = 8 })
rex.bind("ctrl+space>9", "client.tab.goto", { index = 9 })
rex.bind("ctrl+space>p", "client.tab.previous")
rex.bind("ctrl+space>n", "client.tab.next")

-- Sessions (Herdr workspaces)
rex.bind("ctrl+space>shift+c", "session.new")
rex.bind("ctrl+space>shift+r", "session.rename")
rex.bind("ctrl+space>shift+k", "session.close")
rex.bind("ctrl+space>shift+p", "session.previous")
rex.bind("ctrl+space>shift+n", "session.next")
