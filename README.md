# Karabiner-Elements 配置

包含四个配置档和对应的窗口管理脚本。默认启用 `Windows Mode - clean`。在 Finder 选中文件后，按 2.4G Wireless Keyboard 的 `Del` 可将文件移到废纸篓。

## 按键映射

默认配置 `Windows Mode - clean` 的常用操作如下。其他配置档、完整按键表、应用例外和设备 ID 见 [按键映射手册](docs/key-mappings.md)。

| 按下 | 发送或执行 | 用途 |
| --- | --- | --- |
| `Del` | `⌘ + ⌫` | 在 Finder 将选中的文件移到废纸篓，仅限 2.4G Wireless Keyboard |
| `左 Ctrl + C` / `Ctrl + V` / `Ctrl + X` | `⌘ + C` / `⌘ + V` / `⌘ + X` | 复制、粘贴、剪切，部分应用除外 |
| `Home` / `End` | `⌘ + ←` / `⌘ + →` | 移到行首或行尾，部分应用除外 |
| `Alt + Tab` | `⌘ + Tab` | 切换应用，部分远程桌面和虚拟机应用除外 |
| `F5` | `⌘ + R` | 在浏览器中刷新页面 |
| `Esc` / `Ctrl + Esc` | 最小化 / 恢复上次最小化的窗口 | 通过随附脚本操作前台窗口 |
| OG98 小键盘 `0–9` 和 `.` | 主键区的对应字符 | 仅限 OG98 |

## 恢复到 Mac

先安装 Karabiner-Elements（此配置使用 16.1.0）。从 GitHub 下载并解压仓库，在解压目录打开终端，执行下面的命令。命令会先备份现有配置目录，再复制本仓库的配置、规则和脚本。

```sh
(
  set -e
  config_dir="$HOME/.config/karabiner"
  if [ -d "$config_dir" ]; then
    backup_dir="$(mktemp -d "$HOME/.config/karabiner-backup.XXXXXXXX")"
    cp -Rp "$config_dir/." "$backup_dir/"
    printf '已备份到 %s\n' "$backup_dir"
  fi
  mkdir -p "$config_dir"
  cp -Rp assets scripts "$config_dir/"
  cp karabiner.json "$config_dir/karabiner.json"
)
```

换用另一型号的键盘时，可在 Karabiner-EventViewer 查看设备的 Vendor ID 和 Product ID，再更新 Finder 规则的 `device_if`。窗口最小化和恢复脚本通过 macOS 的“系统事件”操作窗口，首次使用时可能需要在系统设置中授权。

## 来源

Windows Shortcuts 规则来自 [rux616/karabiner-windows-mode](https://github.com/rux616/karabiner-windows-mode)，随附 [Unlicense](assets/complex_modifications/windows_shortcuts_rux616.LICENSE.txt)。
