# Space Shortcuts

**English** · [简体中文](README.zh-CN.md) · [Tern Plugins](../README.md)

Jump to one of the first ten Spaces by its sidebar position. Configure the keys after installation.

<img src="assets/preview.png" width="400" alt="Space Shortcuts">

Illustration with sample content.

## Install

```sh
tern plugin install github.com/charlielin/tern-plugins/space-shortcuts
```

## Bind keys

Merge these entries into `keybinds` in Tern’s `settings.json`. Keep unrelated bindings. Choose another modifier if you already use Ctrl + digits for tabs. The plugin registers commands only.

```json
{
  "keybinds": {
    "ctrl+1": "plugin.space-shortcuts.session_1",
    "ctrl+2": "plugin.space-shortcuts.session_2",
    "ctrl+3": "plugin.space-shortcuts.session_3",
    "ctrl+4": "plugin.space-shortcuts.session_4",
    "ctrl+5": "plugin.space-shortcuts.session_5",
    "ctrl+6": "plugin.space-shortcuts.session_6",
    "ctrl+7": "plugin.space-shortcuts.session_7",
    "ctrl+8": "plugin.space-shortcuts.session_8",
    "ctrl+9": "plugin.space-shortcuts.session_9",
    "ctrl+0": "plugin.space-shortcuts.session_10"
  }
}
```

Ctrl + 1 selects the first Space and Ctrl + 0 selects the tenth. Reordering Spaces changes the targets. A missing position does nothing. Remove the bindings when uninstalling.

## Update or remove

```sh
tern plugin install github.com/charlielin/tern-plugins/space-shortcuts --force
```

```sh
tern plugin remove space-shortcuts
```
