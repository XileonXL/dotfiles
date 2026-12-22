rex.bind("ctrl+space>ctrl+space", "pane.send_key", { key = "ctrl+space" })
rex.bind("ctrl+space>c", "client.tab.new")
rex.bind("ctrl+space>shift+2", "pane.split", { direction = "down" })
rex.bind("ctrl+space>shift+5", "pane.split", { direction = "right" })
rex.bind("ctrl+space>shift+6", "client.tab.close")
rex.bind("ctrl+space>x", "client.close")
rex.bind("ctrl+space>r", "client.config.reload")
rex.bind("ctrl+space>m", "edit_config")
rex.bind("ctrl+space>a", "client.tab.next")

rex.bind("ctrl+space>n", "client.tab.next")
rex.bind("ctrl+space>ctrl+n", "client.tab.next")
rex.bind("ctrl+space>ctrl+p", "client.tab.previous")
rex.bind("ctrl+space>1", "client.tab.goto", { index = 1 })
rex.bind("ctrl+space>2", "client.tab.goto", { index = 2 })
rex.bind("ctrl+space>3", "client.tab.goto", { index = 3 })
rex.bind("ctrl+space>4", "client.tab.goto", { index = 4 })
rex.bind("ctrl+space>5", "client.tab.goto", { index = 5 })
rex.bind("ctrl+space>6", "client.tab.goto", { index = 6 })
rex.bind("ctrl+space>7", "client.tab.goto", { index = 7 })
rex.bind("ctrl+space>8", "client.tab.goto", { index = 8 })
rex.bind("ctrl+space>9", "client.tab.goto", { index = 9 })
rex.bind("ctrl+space>,", "client.tab.rename")
rex.bind("ctrl+space>shift+1", "pane.move_to_new_tab")
rex.bind("ctrl+space>left", "pane.focus", { direction = "left" })
rex.bind("ctrl+space>right", "pane.focus", { direction = "right" })
rex.bind("ctrl+space>up", "pane.focus", { direction = "up" })
rex.bind("ctrl+space>down", "pane.focus", { direction = "down" })
rex.bind("ctrl+space>o", "pane.focus_next")
rex.bind("ctrl+space>z", "pane.zoom")
rex.bind("ctrl+space>shift+e", "pane.balance")
rex.bind("ctrl+space>ctrl+left", "pane.resize", { direction = "left", amount = 1 })
rex.bind("ctrl+space>alt+left", "pane.resize", { direction = "left", amount = 5 })
rex.bind("ctrl+space>ctrl+right", "pane.resize", { direction = "right", amount = 1 })
rex.bind("ctrl+space>alt+right", "pane.resize", { direction = "right", amount = 5 })
rex.bind("ctrl+space>ctrl+up", "pane.resize", { direction = "up", amount = 1 })
rex.bind("ctrl+space>alt+up", "pane.resize", { direction = "up", amount = 5 })
rex.bind("ctrl+space>ctrl+down", "pane.resize", { direction = "down", amount = 1 })
rex.bind("ctrl+space>alt+down", "pane.resize", { direction = "down", amount = 5 })
rex.bind("ctrl+space>s", "session.switch")
rex.bind("ctrl+space>w", "pane.go_to")
rex.bind("ctrl+space>shift+4", "session.rename")
rex.bind("ctrl+space>shift+8", "session.previous")
rex.bind("ctrl+space>shift+9", "session.next")
rex.bind("ctrl+space>alt+[BracketLeft]", "pane.copy_mode.enter")
rex.bind("ctrl+space>alt+[BracketRight]", "pane.paste")
rex.bind("ctrl+space>shift+.", "client.palette.toggle")

rex.action{
  name  = "edit_config",
  title = "Edit Rex Config",
  run   = function(ctx)
    local _, err = rex.session.new_split{
      anchor_id = ctx.block_id,
      direction = "horizontal",
      side      = "after",
      focus     = true,
      layout    = rex.layout.block{
        flavor  = "com.superlogical.terminal.shell",
        options = { command = { "nvim", os.getenv("HOME") .. "/.config/rex/init.lua" } },
      },
    }
    if err ~= nil then error(err, 0) end
  end,
}

-- Pastes, without running it, the command Claude Code left for the current tab
rex.action{
  name  = "paste_claude",
  title = "Paste Claude Command",
  run   = function(ctx)
    local info, err = rex.call("session.describe_block", {
      session_id = ctx.session_id,
      block_id   = ctx.block_id,
    })
    if info == nil then error(err, 0) end
    local path = os.getenv("HOME") .. "/.claude/rex-cmd/" .. info.block.window_id
    local f = io.open(path, "r")
    if f == nil then error("no Claude command for this tab", 0) end
    local cmd = f:read("*a")
    f:close()
    local _, paste_err = rex.call("block.event", {
      session_id = ctx.session_id,
      block_id   = ctx.block_id,
      event      = { type = "paste", payload = { text = cmd } },
    })
    if paste_err ~= nil then error(paste_err, 0) end
  end,
}

rex.bind("ctrl+space>p", "paste_claude")
