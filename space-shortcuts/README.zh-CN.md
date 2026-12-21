# Space Shortcuts

[English](README.md) · **简体中文** · [Tern Plugins](../README.zh-CN.md)

按侧栏顺序跳到前十个 Space。安装后需绑定按键。

<img src="assets/preview-cn.png" width="400" alt="Space Shortcuts">

图中使用示例内容，展示插件效果。

## 安装

```sh
tern plugin install github.com/charlielin/tern-plugins/space-shortcuts
```

## 绑定按键

将以下条目合并到 Tern `settings.json` 的 `keybinds` 中，保留其他按键配置。如果 Ctrl 加数字已用于切换标签页，请换用其他组合键。插件只注册命令。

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

Ctrl + 1 选择第一个 Space，Ctrl + 0 选择第十个。拖动 Space 排序后，目标随位置变化。对应位置不存在时不执行操作。卸载时请一并移除绑定。

## 更新或移除

```sh
tern plugin install github.com/charlielin/tern-plugins/space-shortcuts --force
```

```sh
tern plugin remove space-shortcuts
```
