# Markdown Colors

[English](README.md) · **简体中文** · [Tern Plugins](../README.zh-CN.md)

用当前主题的语法配色突出 Markdown 标题和行内代码。

<img src="assets/preview-cn.png" width="400" alt="Markdown Colors">

图中使用示例内容，展示插件效果。

## 安装

```sh
tern plugin install github.com/charlielin/tern-plugins/markdown-colors
```

在 Tern 的 Markdown 阅读器中打开 `.md` 文件。一级到六级标题使用关键字颜色 `--tk-keyword`，行内代码使用数字颜色 `--tk-number`。代码块保留原有语法高亮。切换主题后颜色随之变化。

## 更新或移除

```sh
tern plugin install github.com/charlielin/tern-plugins/markdown-colors --force
```

```sh
tern plugin remove markdown-colors
```
