---
description: How to hand blocked commands to the user inside Rex or tmux
---

# Rex and tmux Workflow

## Blocked Commands
When a command is blocked (permission denial, auto mode classifier) and the user must run it themselves:

- If `$REX_BLOCK` is set, write the command (without the leading `!`, no trailing
  newline) to the per-tab file `~/.claude/rex-cmd/<window_id>`:
  Use a quoted heredoc so that `$` and backticks reach the file untouched:

  ```sh
  mkdir -p ~/.claude/rex-cmd
  win=$(rex block inspect "$REX_BLOCK" --json | jq -r .block.window_id)
  printf '%s' "$(cat <<'CMD'
  <command>
  CMD
  )" > ~/.claude/rex-cmd/"$win"
  ```
- Else if `$TMUX_PANE` is set, store the command in the per-pane tmux buffer:
  `tmux set-buffer -b "claude-$TMUX_PANE" -- "<command>"` (without the leading `!`)
- Tell the user to type `!` and press `prefix + p` (prefix is `Ctrl+Space`)
- Still show the command in the reply so it can be reviewed before running
- Never use `pbcopy`: the system clipboard is shared across all Claude sessions
- Outside Rex and tmux, give the command as plain text

In Rex, the `paste_claude` action in `~/.config/rex/init.lua`, bound to `prefix + p`,
pastes the file of the current tab: every pane in a tab shares it, and the last command
written wins.

In tmux, the `prefix + p` binding in `~/.tmux.conf` pastes the `claude-#{pane_id}` buffer, so each session only receives its own command.
