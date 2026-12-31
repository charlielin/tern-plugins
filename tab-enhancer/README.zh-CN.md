# Tab Enhancer

[English](README.md) · **简体中文** · [Tern Plugins](../README.zh-CN.md)

为侧栏标签编号，显示程序图标并简化 Pi 标题。

<img src="assets/preview-cn.png" width="400" alt="Tab Enhancer">

图中使用示例内容，展示插件效果。

## 安装

需要 Tern 1.0.8 或更新版本。

```sh
tern plugin install github.com/charlielin/tern-plugins/tab-enhancer
```

每个 Space 从 1 开始编号，拖动标签后自动更新。使用 Tern 的分组或排序时，编号仍跟随标签在原 Space 中的位置，不随显示位置改变。编号仅用于显示，插件不绑定按键。手动命名的标签保留原名。

Shell 和 Antigravity CLI 按程序标记识别。Pi 和 Yazi 依赖原始标题中的 `π - ` 和 `Yazi: `，自定义标题格式可能导致图标不匹配。

## 更换图标

本地链接插件后，将图片放入 `icons/`，修改 `icons.css` 的图片路径，再执行 `tern plugin reload tab-enhancer`。如果仍显示缓存图片，可换用新文件名。序号间距在 `tab-numbers.css` 中调整。

## 图标来源

[Shell 图标](icons/shell/rex-shell.svg) 采用 [Rex Beta 的终端符号](icons/shell/rex-terminal-original.svg) 和圆角底板。两个 SVG 文件均随插件提供。

[Pi](https://github.com/homarr-labs/dashboard-icons/blob/main/svg/pi-coding-agent.svg) · [Pi color](https://pi.dev/logo-auto.svg) · [Yazi](https://yazi-rs.github.io/webp/logo.webp) · [Antigravity](https://antigravity.google/assets/image/antigravity-logo.png)

## 更新或移除

```sh
tern plugin install github.com/charlielin/tern-plugins/tab-enhancer --force
```

```sh
tern plugin remove tab-enhancer
```
