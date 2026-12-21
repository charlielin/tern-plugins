# Markdown Colors

**English** · [简体中文](README.zh-CN.md) · [Tern Plugins](../README.md)

Use your theme’s syntax colors for headings and inline code in Markdown files.

<img src="assets/preview.png" width="400" alt="Markdown Colors">

Illustration with sample content.

## Install

```sh
tern plugin install github.com/charlielin/tern-plugins/markdown-colors
```

Open a `.md` file in Tern’s Markdown reader. Headings at levels 1–6 use the keyword color (`--tk-keyword`). Inline code uses the number color (`--tk-number`). Fenced code blocks keep their syntax highlighting. Switching themes changes both colors automatically.

## Update or remove

```sh
tern plugin install github.com/charlielin/tern-plugins/markdown-colors --force
```

```sh
tern plugin remove markdown-colors
```
