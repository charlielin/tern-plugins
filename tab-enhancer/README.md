# Tab Enhancer

**English** · [简体中文](README.zh-CN.md) · [Tern Plugins](../README.md)

Number sidebar tabs, show program icons and shorten Pi titles.

<img src="assets/preview.png" width="400" alt="Tab Enhancer">

Illustration with sample content.

## Install

Requires Tern 1.0.8 or later.

```sh
tern plugin install github.com/charlielin/tern-plugins/tab-enhancer
```

Each Space starts at 1. Drag a tab to change its number. When Tern groups or sorts tabs, numbers follow their positions in the original Space rather than their displayed order. Numbers are visual labels. The plugin assigns no shortcuts. Manually named tabs keep their names.

Shell and Antigravity CLI use program markers. Pi and Yazi rely on the original title containing `π - ` or `Yazi: `. Custom title formats may prevent a match.

## Customize icons

In a linked checkout, edit `icons.css` to point at a file under `icons/`, then run `tern plugin reload tab-enhancer`. Use a new filename if Tern caches an old image. Change `tab-numbers.css` to adjust spacing.

## Icon sources

The [Shell icon](icons/shell/rex-shell.svg) uses the [terminal glyph from Rex Beta](icons/shell/rex-terminal-original.svg) on a rounded background. Both SVGs are bundled.

[Pi](https://github.com/homarr-labs/dashboard-icons/blob/main/svg/pi-coding-agent.svg) · [Pi color](https://pi.dev/logo-auto.svg) · [Yazi](https://yazi-rs.github.io/webp/logo.webp) · [Antigravity](https://antigravity.google/assets/image/antigravity-logo.png)

## Update or remove

```sh
tern plugin install github.com/charlielin/tern-plugins/tab-enhancer --force
```

```sh
tern plugin remove tab-enhancer
```
