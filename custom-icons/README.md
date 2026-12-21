# Tern 标签图标与编号

统一插件 `custom-icons` 1.2.0。

| 程序 | 当前图标 | 识别方式 |
| --- | --- | --- |
| Pi | 白色 Pi 标志 | 悬停提示中的原始标题含 `π - ` |
| Shell | Rex 风格圆角终端 | `data-program="shell"` |
| Yazi | 官网小鸭子 | 原始标题含 `Yazi: ` |
| Antigravity CLI | 官网彩色标志 | 命令名 `agy` 或 `antigravity` |

Pi 标签页会自动隐藏可见名称中的 `π - `，跟随原始标题更新，尊重手动命名。悬停提示仍包含原始标题。若禁用或修改 Yazi 的标题格式，对应 CSS 规则也需要调整。

## 在另一台 Mac 安装

用有仓库访问权限的 GitHub 账号克隆仓库，从仓库根目录执行以下命令。

```bash
tern plugin link "$PWD/custom-icons"
tern plugin list
```

若之前装过独立的 `pi-icon` 和 `shell-icon`，在统一插件加载为 `ready` 后删除旧插件，避免重复加载：

```bash
tern plugin remove pi-icon
tern plugin remove shell-icon
tern plugin reload
```

若找不到 `tern` 命令，使用 `/Applications/Tern.app/Contents/MacOS/tern`。

## 标签页序号

每个 Space 内的侧栏标签从 1 开始编号，显示在图标左侧；顺序对应 `Ctrl+1…9`，第 10 个标签对应 `Ctrl+0`。超过 10 个的标签继续显示序号，但这些数字快捷键只能直达前 10 个。

序号按标签在界面中的位置生成，拖动排序后自动对应新位置，不修改标签名称。`tab-numbers.css` 控制位置和外观，序号与 Space 名称左对齐，序号按实际宽度排版，图标间距为 4px；`window.luau` 按每组最大标签数生成规则，新建或关闭标签后自动更新。

## 新增或切换图标

- 图标文件统一放入 `icons/程序名/`。
- 所有匹配规则和图片引用集中在 `icons.css`。
- 图片路径相对于 `plugin.toml`，不绑定用户名或机器路径。
- 修改完成后执行 `tern plugin reload custom-icons`。
- Tern 会缓存同路径图片；替换图片内容后若仍显示旧图，可另存为新文件名，再更新 CSS 引用。
- Pi 彩色版本为 `icons/pi/pi-color.svg`，在 CSS 的 Pi 规则中替换文件名即可。

`window.luau` 负责 Pi 标题处理、标签序号规则，以及 Antigravity CLI 的命令图标注册。Antigravity CLI 使用 `rocket` 作为图标标记，再由 CSS 替换为官方图片；规则只作用于对应窗格的图标，支持与 Pi 同标签页分屏。

重启恢复时，Tern 的程序标识可能暂时变为 `shell`。Pi 和 Yazi 的图标按原始标题识别，不依赖程序标识的具体值。标题初始化会在启动后 10 秒内有限补查，并响应标题、焦点、目录及窗格创建事件，以覆盖异步恢复过程。

## 图标来源

- Antigravity CLI：https://antigravity.google/assets/image/antigravity-logo.png
- Pi 白色：https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/pi-coding-agent.svg
- Pi 彩色：https://pi.dev/logo-auto.svg
- Yazi：https://yazi-rs.github.io/webp/logo.webp
- Shell：符号来自本机 Rex Beta 的 `terminal.svg`，底板及配色按截图重建；原始符号保留为 `icons/shell/rex-terminal-original.svg`。
