# Tern Plugins

[English](README.md) · **简体中文**

本仓库包含三个 [Tern](https://docs.stencil.so/tern/) 插件，并提供独立维护的 Agent Panel 的安装入口。各插件均可按需安装。已在 macOS 的 Tern 1.0.1 上验证。

## [Agent Panel](https://github.com/charlielin/tern-agent-panel/blob/main/README.zh-CN.md)

在侧栏查看各会话的 Agent 状态，点击跳转到对应窗格。

<img src="https://raw.githubusercontent.com/charlielin/tern-agent-panel/main/assets/agent-panel.png" width="320" alt="Agent Panel">

```sh
tern plugin install github.com/charlielin/tern-agent-panel
```

## [Tab Enhancer](tab-enhancer/README.zh-CN.md)

为侧栏标签编号，显示程序图标并简化 Pi 标题。

<img src="tab-enhancer/assets/preview-cn.png" width="320" alt="Tab Enhancer">

```sh
tern plugin install github.com/charlielin/tern-plugins/tab-enhancer
```

## [Markdown Colors](markdown-colors/README.zh-CN.md)

用当前主题的语法配色突出 Markdown 标题和行内代码。

<img src="markdown-colors/assets/preview-cn.png" width="320" alt="Markdown Colors">

```sh
tern plugin install github.com/charlielin/tern-plugins/markdown-colors
```

## [Space Shortcuts](space-shortcuts/README.zh-CN.md)

按侧栏顺序跳到前十个 Space。安装后需绑定按键。

<img src="space-shortcuts/assets/preview-cn.png" width="320" alt="Space Shortcuts">

```sh
tern plugin install github.com/charlielin/tern-plugins/space-shortcuts
```

## 升级和本地开发

已安装的副本可在安装命令末尾追加 `--force` 更新。`custom-icons` 更名为 `tab-enhancer`，`md-reader-colors` 更名为 `markdown-colors`。安装新版前用 `tern plugin remove` 移除旧 ID，本地链接则用 `tern plugin unlink`。Agent Panel 保留原 ID。

本地开发时按目录逐个链接。可将下方 `tab-enhancer` 换成其他插件目录名。

```sh
git clone https://github.com/charlielin/tern-plugins.git
cd tern-plugins
tern plugin link "$PWD/tab-enhancer"
tern plugin reload tab-enhancer
tern plugin list
```
