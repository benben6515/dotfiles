# Herdr: wallpaper picker

A [Herdr](https://herdr.dev) setup for picking the window background from a folder of
pictures, with live preview of pane opacity and border colour.

```
.config/herdr-app/
  mods/wallpaper/     the picker (a patched copy of CodeyPacker/herdr-mods wallpaper)
  mods/tmux-agents/   Ctrl+Space prefix menu; `w` opens the picker
  sync-wallpapers.sh  fills ~/Pictures/herdr from the Omarchy wallpapers
```

## Install

Herdr reads `~/.config/herdr-app/mods/<name>/`. Copy both mod folders there (or symlink
them). Herdr writes `gpui-kit.d.ts` and `jsconfig.json` into each mod folder itself; they
are not kept here.

```sh
cp -r .config/herdr-app/mods/* ~/.config/herdr-app/mods/
sh .config/herdr-app/sync-wallpapers.sh     # 98 pictures, 10 MB
herdr-app check ~/.config/herdr-app/mods/wallpaper
```

Two more pieces live in files that are personal and not kept here:

- `keys.json`: `"f3": "layout.toggle:<block id>"` under `"layout:omarchy"` shows or hides the
  side panel. `<block id>` is the id of the wallpaper block in `layouts/omarchy.json`.
- `layouts/omarchy.json`: the side panel is a block
  `{ "type": "block", "content": { "mod": "wallpaper" }, "size": { "px": 320 } }` beside the
  main column. Without it the picker only opens as a window.

## Use

`Ctrl+Space w` opens the picker. Arrows or `hjkl` move through the pictures and set each one
at once. `Enter` goes to pane opacity (`left`/`right` 5 %, `shift` 1 %), then to borders
(Theme, Light, Dark, None), then keeps everything. `Esc` or closing the window puts back what
was there. `f` picks another picture folder; the default is `~/Pictures/herdr`.

## Local patches to the upstream mod

The upstream file is `wallpaper/mods/wallpaper/main.js` in
[CodeyPacker/herdr-mods](https://github.com/CodeyPacker/herdr-mods). Three changes make it
work on the Omarchy layout:

- `setTree()` sends `layout.set` through `herdr-app do` instead of `run()`. `run()` refuses
  arguments nested more than 16 levels deep; Omarchy nests 19.
- `bgTarget()` finds the node that actually shows the picture. Omarchy keeps it on an inner
  column, which covers a picture set on the document node, so upstream's write was never
  visible. Ancestors' pictures are removed on the way so they cannot cover the new one.
- A failed `layout.set` is shown in the panel instead of failing silently.

An update from upstream will overwrite these; re-apply them if the layout is still deep.
