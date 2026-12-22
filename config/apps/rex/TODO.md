# Rex settings not tracked in init.lua

Set these by hand in the app (`Cmd+,`) on a new machine. As of Rex 1.0.1,
`init.lua` cannot hold general settings.

## Font

Settings > Terminal > Typography

- Font: UbuntuMono Nerd Font
- Size: 22

## Window appearance

1. Enable Developer Mode.
2. Developer > Experimental Features: enable Advanced appearance.
3. Interface > Appearance: enable advanced customization and set:

- Transparency: 20%
- Blur: 40%
- Saturation: 100%
- Brightness: 0%

## Pending

- [ ] `prefix w` does nothing: `pane.go_to` reports it is not available in
  Rex 1.0.1. Find a replacement or retry after an update. Use `prefix s` for
  sessions meanwhile.
- [ ] Move these to `init.lua` once Rex supports general settings through `rex.set`.
- [ ] Optional: script the font with `rex do`
  (`client.setting.terminal.typography.font` and `.size`). Needs Remote Control
  enabled under Settings > General.
