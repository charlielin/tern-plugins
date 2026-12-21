# Tern Plugins

**English** · [简体中文](README.zh-CN.md)

Four independent plugins for [Tern](https://docs.stencil.so/tern/). Run the install command for each plugin you want. Tested on macOS with Tern 1.0.1.

## [Agent Panel](agent-panel/README.md)

See agent status across sessions and click a row to focus its pane.

<img src="agent-panel/assets/agent-panel-en.png" width="320" alt="Agent Panel">

```sh
tern plugin install github.com/charlielin/tern-plugins/agent-panel
```

## [Tab Enhancer](tab-enhancer/README.md)

Number sidebar tabs, show program icons and shorten Pi titles.

<img src="tab-enhancer/assets/preview.png" width="320" alt="Tab Enhancer">

```sh
tern plugin install github.com/charlielin/tern-plugins/tab-enhancer
```

## [Markdown Colors](markdown-colors/README.md)

Use your theme’s syntax colors for headings and inline code in Markdown files.

<img src="markdown-colors/assets/preview.png" width="320" alt="Markdown Colors">

```sh
tern plugin install github.com/charlielin/tern-plugins/markdown-colors
```

## [Space Shortcuts](space-shortcuts/README.md)

Jump to one of the first ten Spaces by its sidebar position. Configure the keys after installation.

<img src="space-shortcuts/assets/preview.png" width="320" alt="Space Shortcuts">

```sh
tern plugin install github.com/charlielin/tern-plugins/space-shortcuts
```

## Upgrading and local development

For installed copies, repeat the install command with `--force`. Before switching from `custom-icons` to `tab-enhancer` or from `md-reader-colors` to `markdown-colors`, remove the old ID with `tern plugin remove` or use `tern plugin unlink` for a linked copy. Agent Panel keeps its ID.

To develop locally, link one plugin directory at a time. Replace `tab-enhancer` with the desired directory name.

```sh
git clone https://github.com/charlielin/tern-plugins.git
cd tern-plugins
tern plugin link "$PWD/tab-enhancer"
tern plugin reload tab-enhancer
tern plugin list
```
