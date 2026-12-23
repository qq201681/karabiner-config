# Karabiner-Elements 按键映射手册

本手册对应仓库的 [karabiner.json](../karabiner.json)。恢复步骤见 [README](../README.md#恢复到-mac)。仓库随附的 Windows Shortcuts 规则文件也可以在 Karabiner 中单独导入。下表以各配置档实际保存的映射为准。

| 配置档 | 适用场景 | 设备范围 |
| --- | --- | --- |
| [Windows Mode - clean](#windows-mode---clean) | 默认配置。Windows 风格快捷键、Finder 废纸篓、窗口管理 | 大部分规则适用于当前配置档下的键盘。Finder 的 `Del` 和 OG98 小键盘有各自的设备限制 |
| [🐈‍⬛](#cat-profile) | Windows 风格快捷键，交换 Fn 与左 Ctrl，并支持 Caps Lock 组合输入 | 配置档名称是昵称，规则没有按设备型号筛选 |
| [durgod](#durgod) | Windows 风格快捷键、Finder 文件操作、Caps Lock 组合输入 | 规则没有按设备型号筛选。使用该配置档的其他键盘也会应用 |
| [zero](#zero) | 临时使用系统默认按键行为 | 配置档没有按键映射 |

## 怎么读表

- **按下**列是 Karabiner 收到的按键。Windows 键盘的 Alt 通常对应 Mac 的 Option，Win 通常对应 Command（⌘）。可用 Karabiner-EventViewer 查看实际事件。
- **输出**列是配置发送的 Mac 按键或执行的动作。示例中的 `Del` 和 `Backspace（⌫）` 是两个不同的按键事件。Mac 键帽写着 Delete 的退格键通常是后者。
- 简单映射先执行，复杂映射按配置从上到下匹配。**规则**列是配置中的顺序，同一编号的多行属于同一条规则。前面的规则若已匹配，同一事件就不会落到后面的重复规则。
- **条件**列的「允许其他修饰键」对应配置的 `optional: ["any"]`。应用组列出配置中实际匹配的标识符。未列应用条件的映射没有前台应用过滤。
- 所有配置档的虚拟键盘类型均为 ANSI。表格逐条列出启用配置档后加载的规则，包括条件重叠的条目。

## Windows Mode - clean

这是仓库默认启用的配置。Finder 中选中文件后，**2.4G Wireless Keyboard 的 `Del` → 左 ⌘ + ⌫ → 移到废纸篓**。设备 ID 是 VID `0x3151` / PID `0x4011`。OG98 的小键盘数字和小数点单独转换成主键区字符，设备 ID 是 VID `0x3151` / PID `0x4015`。

- `Esc` 最小化前台窗口，`Ctrl + Esc` 恢复上次最小化的窗口。脚本依赖 macOS 的窗口控制权限。
- `⌘ + 1` 打开 Finder，`⌘ + 2…9` 读取当前 Mac 的 Dock 固定应用列表第 1…8 项。这些快捷键有应用例外，见表中的应用组 2。
- `⌘ + L` 和 `Ctrl + Alt + L` 分别有两条相同输入的规则。锁屏排在睡眠之前，因此表中的后置睡眠规则被覆盖。

### 复杂映射

| 规则 | 按下 | 输出 | 条件 |
| --- | --- | --- | --- |
| 1 | `Del` | `左 ⌘ + Backspace（⌫）`（长按不重复） | 仅 Finder；仅 2.4G Wireless Keyboard（VID 0x3151 / PID 0x4011） |
| 2 | `Ctrl + Esc` | 脚本恢复上次最小化的窗口 | 允许其他修饰键 |
| 2 | `Esc` | 脚本最小化前台窗口 | 允许其他修饰键 |
| 3 | `Ctrl + Insert` | `⌘ + C` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 4 | `Shift + Insert` | `⌘ + V` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 5 | `Ctrl + Shift + Home` | `⌘ + Shift + ↑` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 6 | `Shift + Home` | `⌘ + Shift + ←` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 7 | `Ctrl + Home` | `⌘ + ↑` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 8 | `Home` | `⌘ + ←` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 9 | `Ctrl + Shift + End` | `⌘ + Shift + ↓` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 10 | `Shift + End` | `⌘ + Shift + →` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 11 | `Ctrl + End` | `⌘ + ↓` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 12 | `End` | `⌘ + →` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 13 | `Ctrl + ←` | `Alt + ←` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 14 | `Ctrl + Shift + ←` | `Alt + Shift + ←` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 15 | `Ctrl + →` | `Alt + →` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 16 | `Ctrl + Shift + →` | `Alt + Shift + →` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 17 | `Ctrl + Backspace（⌫）` | `Alt + Backspace（⌫）` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 18 | `Ctrl + Del` | `Alt + Del` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 19 | `Ctrl + Enter` | `⌘ + Enter` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 20 | `Ctrl + Shift + Enter` | `⌘ + Shift + Enter` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 21 | `Ctrl + A` | `⌘ + A` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 22 | `Ctrl + B` | `⌘ + B` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 23 | `左 Ctrl + C` | `⌘ + C` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 24 | `Ctrl + F` | `⌘ + F` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 25 | `Ctrl + I` | `⌘ + I` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 26 | `Ctrl + N` | `⌘ + N` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 27 | `Ctrl + O` | `⌘ + O` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 28 | `Ctrl + P` | `⌘ + P` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 29 | `Ctrl + R` | `⌘ + R` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 30 | `Ctrl + S` | `⌘ + S` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 31 | `Ctrl + T` | `⌘ + T` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 32 | `Ctrl + U` | `⌘ + U` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 33 | `Ctrl + V` | `⌘ + V` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 34 | `Ctrl + W` | `⌘ + W` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 35 | `Ctrl + X` | `⌘ + X` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 36 | `Ctrl + Y` | `⌘ + Y` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 37 | `Ctrl + Z` | `⌘ + Z` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 38 | `Ctrl + 空格` | `Ctrl + 空格` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 39 | `F1` | `⌘ + Q` | 允许其他修饰键 |
| 39 | `brightness_down`（`apple_vendor_keyboard_key_code: brightness_down`） | `⌘ + Q` | 允许其他修饰键 |
| 39 | `display_brightness_decrement`（`consumer_key_code: display_brightness_decrement`） | `⌘ + Q` | 允许其他修饰键 |
| 39 | `display_brightness_decrement`（`key_code: display_brightness_decrement`） | `⌘ + Q` | 允许其他修饰键 |
| 39 | `apple_display_brightness_decrement`（`key_code: apple_display_brightness_decrement`） | `⌘ + Q` | 允许其他修饰键 |
| 39 | `apple_top_case_display_brightness_decrement`（`key_code: apple_top_case_display_brightness_decrement`） | `⌘ + Q` | 允许其他修饰键 |
| 39 | `vk_consumer_brightness_down`（`key_code: vk_consumer_brightness_down`） | `⌘ + Q` | 允许其他修饰键 |
| 40 | `F3` | `⌘ + F` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 40 | `Mission Control`（`apple_vendor_keyboard_key_code: mission_control`） | `⌘ + F` | 排除 [应用组 1](#app-group-1)；允许其他修饰键 |
| 41 | `F4` | `⌘ + W` | 另允许 Caps Lock |
| 41 | `Spotlight`（`apple_vendor_keyboard_key_code: spotlight`） | `⌘ + W` | 另允许 Caps Lock |
| 41 | `Launchpad`（`apple_vendor_keyboard_key_code: launchpad`） | `⌘ + W` | 另允许 Caps Lock |
| 42 | `F6` | `Spotlight`（`apple_vendor_keyboard_key_code: spotlight`） | 另允许 Caps Lock |
| 43 | `⌘ + 1`（`key_code: 1`） | 打开 Finder | 排除 [应用组 2](#app-group-2)；允许其他修饰键 |
| 44 | `⌘ + 2`（`key_code: 2`） | 打开 Dock 固定应用列表第 1 项 | 排除 [应用组 2](#app-group-2)；允许其他修饰键 |
| 45 | `⌘ + 3`（`key_code: 3`） | 打开 Dock 固定应用列表第 2 项 | 排除 [应用组 2](#app-group-2)；允许其他修饰键 |
| 46 | `⌘ + 4`（`key_code: 4`） | 打开 Dock 固定应用列表第 3 项 | 排除 [应用组 2](#app-group-2)；允许其他修饰键 |
| 47 | `⌘ + 5`（`key_code: 5`） | 打开 Dock 固定应用列表第 4 项 | 排除 [应用组 2](#app-group-2)；允许其他修饰键 |
| 48 | `⌘ + 6`（`key_code: 6`） | 打开 Dock 固定应用列表第 5 项 | 排除 [应用组 2](#app-group-2)；允许其他修饰键 |
| 49 | `⌘ + 7`（`key_code: 7`） | 打开 Dock 固定应用列表第 6 项 | 排除 [应用组 2](#app-group-2)；允许其他修饰键 |
| 50 | `⌘ + 8`（`key_code: 8`） | 打开 Dock 固定应用列表第 7 项 | 排除 [应用组 2](#app-group-2)；允许其他修饰键 |
| 51 | `⌘ + 9`（`key_code: 9`） | 打开 Dock 固定应用列表第 8 项 | 排除 [应用组 2](#app-group-2)；允许其他修饰键 |
| 52 | `左 ⌘` | `左 ⌘`<br>单按：`Spotlight`（`apple_vendor_keyboard_key_code: spotlight`） | — |
| 53 | `⌘ + L` | `Ctrl + ⌘ + Q` | 允许其他修饰键 |
| 54 | `⌘ + L` | `Ctrl + Shift + 电源键` | 允许其他修饰键 |
| 55 | `Ctrl + Alt + L` | `Ctrl + ⌘ + Q` | 允许其他修饰键 |
| 56 | `Ctrl + Alt + L` | `Ctrl + Shift + 电源键` | 允许其他修饰键 |
| 57 | `Ctrl + Insert` | `⌘ + C` | 排除 [应用组 3](#app-group-3)；允许其他修饰键 |
| 58 | `Shift + Insert` | `⌘ + V` | 排除 [应用组 3](#app-group-3)；允许其他修饰键 |
| 59 | `Ctrl + /` | `⌘ + /` | 排除 [应用组 3](#app-group-3)；允许其他修饰键 |
| 60 | `Alt + F4` | `⌘ + Q` | 排除 [应用组 3](#app-group-3)；允许其他修饰键 |
| 61 | `Ctrl + Shift + C` | `⌘ + C` | 仅 [应用组 4](#app-group-4)；允许其他修饰键 |
| 62 | `Ctrl + Shift + V` | `⌘ + V` | 仅 [应用组 4](#app-group-4)；允许其他修饰键 |
| 63 | `Ctrl + H` | `⌘ + Y` | 仅 [应用组 5](#app-group-5)；允许其他修饰键 |
| 64 | `Ctrl + L` | `⌘ + L` | 仅 [应用组 5](#app-group-5)；允许其他修饰键 |
| 65 | `Ctrl + F4` | `⌘ + W` | 仅 [应用组 6](#app-group-6)；允许其他修饰键 |
| 66 | `F5` | `⌘ + R` | — |
| 66 | `听写键`（`consumer_key_code: dictation`） | `⌘ + R` | 允许其他修饰键 |
| 67 | `F5` | `⌘ + R` | 仅 [应用组 6](#app-group-6)；允许其他修饰键 |
| 68 | `小键盘 0` | `0`（`key_code: 0`） | 仅 OG98（VID 0x3151 / PID 0x4015） |
| 68 | `小键盘 1` | `1`（`key_code: 1`） | 仅 OG98（VID 0x3151 / PID 0x4015） |
| 68 | `小键盘 2` | `2`（`key_code: 2`） | 仅 OG98（VID 0x3151 / PID 0x4015） |
| 68 | `小键盘 3` | `3`（`key_code: 3`） | 仅 OG98（VID 0x3151 / PID 0x4015） |
| 68 | `小键盘 4` | `4`（`key_code: 4`） | 仅 OG98（VID 0x3151 / PID 0x4015） |
| 68 | `小键盘 5` | `5`（`key_code: 5`） | 仅 OG98（VID 0x3151 / PID 0x4015） |
| 68 | `小键盘 6` | `6`（`key_code: 6`） | 仅 OG98（VID 0x3151 / PID 0x4015） |
| 68 | `小键盘 7` | `7`（`key_code: 7`） | 仅 OG98（VID 0x3151 / PID 0x4015） |
| 68 | `小键盘 8` | `8`（`key_code: 8`） | 仅 OG98（VID 0x3151 / PID 0x4015） |
| 68 | `小键盘 9` | `9`（`key_code: 9`） | 仅 OG98（VID 0x3151 / PID 0x4015） |
| 68 | `小键盘 .` | `.` | 仅 OG98（VID 0x3151 / PID 0x4015） |
| 69 | `Alt + Tab` | `⌘ + Tab` | 排除 [应用组 2](#app-group-2)；允许其他修饰键 |

<a name="cat-profile"></a>

## 🐈‍⬛

Fn 与左 Ctrl 的交换属于简单映射，依赖设备能向 Karabiner 发送 Fn 事件。输入源为英语时，按住 Caps Lock 再按 `A / O / U` 发送用于输入 `ä / ö / ü` 的序列。加 Shift 发送大写序列。最终字符还依赖 macOS 输入法对该组合的解释。

### 简单映射

| 按下 | 输出 |
| --- | --- |
| `Fn`（`apple_vendor_top_case_key_code: keyboard_fn`） | `左 Ctrl` |
| `左 Ctrl` | `Fn`（`apple_vendor_top_case_key_code: keyboard_fn`） |
| `非美式反斜线键` | `反引号 / 波浪号键` |

### 复杂映射

| 规则 | 按下 | 输出 | 条件 |
| --- | --- | --- | --- |
| 1 | `左 ⌘` | `左 Alt` | 允许其他修饰键 |
| 1 | `左 Alt` | `左 ⌘` | 允许其他修饰键 |
| 2 | `右 ⌘` | `右 Alt` | 允许其他修饰键 |
| 2 | `右 Alt` | `右 ⌘` | 允许其他修饰键 |
| 3 | `Alt + Tab` | `左 ⌘ + Tab` | 允许其他修饰键 |
| 3 | `Alt + 左 Shift + Tab` | `左 ⌘ + 左 Shift + Tab` | 允许其他修饰键 |
| 4 | `左 ⌘ + Tab` | `左 ⌘ + 左 Alt + 0`（`key_code: 0`） | 允许其他修饰键 |
| 5 | `左 Alt + U` | `U` | 允许其他修饰键 |
| 6 | `左 Alt + 反引号 / 波浪号键` | `左 Alt + 左 ⌘ + 左 Ctrl + 反引号 / 波浪号键` | 允许其他修饰键 |
| 7 | `左 Alt + E` | `左 ⌘ + 左 Alt + 左 Ctrl + E` | 允许其他修饰键 |
| 8 | `Ctrl + A` | `左 ⌘ + A` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 9 | `Ctrl + B` | `⌘ + B` | 排除 [应用组 8](#app-group-8)；允许其他修饰键 |
| 10 | `Ctrl + C` | `左 ⌘ + C` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 10 | `Ctrl + V` | `左 ⌘ + V` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 10 | `Ctrl + X` | `左 ⌘ + X` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 11 | `Ctrl + I` | `⌘ + I` | 排除 [应用组 8](#app-group-8)；允许其他修饰键 |
| 12 | `Ctrl + F` | `左 ⌘ + F` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 12 | `Ctrl + G` | `左 ⌘ + G` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 13 | `Ctrl + L` | `左 ⌘ + L` | 仅 [应用组 9](#app-group-9)；允许其他修饰键 |
| 14 | `Ctrl + N` | `左 ⌘ + N` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 15 | `Ctrl + S` | `左 ⌘ + S` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 16 | `Ctrl + T` | `⌘ + T` | 排除 [应用组 8](#app-group-8)；允许其他修饰键 |
| 17 | `Ctrl + W` | `左 ⌘ + W` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 18 | `Ctrl + Y` | `左 ⌘ + 左 Shift + Z` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 19 | `Ctrl + Z` | `左 ⌘ + Z` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 20 | `Ctrl + Esc` | `Launchpad` | 排除 [应用组 10](#app-group-10) |
| 21 | `Alt + F4` | `左 ⌘ + Q` | 排除 [应用组 10](#app-group-10) |
| 22 | `Home` | `⌘ + ←` | 排除 [应用组 8](#app-group-8) |
| 23 | `Shift + Home` | `⌘ + Shift + ←` | 排除 [应用组 8](#app-group-8) |
| 24 | `Ctrl + Home` | `⌘ + ↑` | 排除 [应用组 8](#app-group-8)；另允许 Shift |
| 25 | `End` | `⌘ + →` | 排除 [应用组 8](#app-group-8) |
| 26 | `Shift + End` | `⌘ + Shift + →` | 排除 [应用组 8](#app-group-8) |
| 27 | `Ctrl + End` | `⌘ + ↓` | 排除 [应用组 8](#app-group-8)；另允许 Shift |
| 28 | `Ctrl + ←` | `左 Alt + ←` | 排除 [应用组 7](#app-group-7)；另允许 Shift |
| 28 | `Ctrl + →` | `左 Alt + →` | 排除 [应用组 7](#app-group-7)；另允许 Shift |
| 29 | `Ctrl + ↑` | `↑` | 排除 [应用组 11](#app-group-11)；另允许 Shift |
| 29 | `Ctrl + ↓` | `↓` | 排除 [应用组 11](#app-group-11)；另允许 Shift |
| 30 | `⌘ + L` | 运行 `CGSession -suspend` | 允许其他修饰键 |
| 31 | `Ctrl + Shift + Esc` | 打开活动监视器 | 排除 [应用组 10](#app-group-10) |
| 32 | `Enter` | `右 ⌘ + O` | 仅 Finder；允许其他修饰键 |
| 33 | `F2` | `Enter` | 仅 Finder；允许其他修饰键 |
| 33 | `display_brightness_decrement`（`consumer_key_code: display_brightness_decrement`） | `Enter` | 仅 Finder；允许其他修饰键 |
| 33 | `brightness_down`（`apple_vendor_keyboard_key_code: brightness_down`） | `Enter` | 仅 Finder；允许其他修饰键 |
| 34 | `Ctrl + 鼠标左键` | `⌘ + 鼠标左键` | 允许其他修饰键 |
| 35 | `Ctrl + Home` | `⌘ + ↑` | 排除 [应用组 8](#app-group-8)；另允许 Shift |
| 36 | `End` | `⌘ + →` | 排除 [应用组 8](#app-group-8) |
| 37 | `Ctrl + R` | `左 ⌘ + R` | 仅 [应用组 9](#app-group-9)；允许其他修饰键 |
| 38 | `Ctrl + Shift + Esc` | 打开活动监视器 | 排除 [应用组 10](#app-group-10) |
| 39 | `F2` | `Enter` | 仅 Finder |
| 40 | `Ctrl + 鼠标左键` | `⌘ + 鼠标左键` | 允许其他修饰键 |
| 41 | `Caps Lock` | 设置 `caps_lock pressed` = `1`<br>松开：设置 `caps_lock pressed` = `0` | 键盘类型为 ANSI / ISO；输入源语言为英语；允许其他修饰键 |
| 41 | `Caps Lock` | 单按：`无按键输出` | 键盘类型为 ANSI / ISO；输入源语言为英语；允许其他修饰键 |
| 42 | `A` | `左 Alt + U` → `A` → `无按键输出` | 按住 Caps Lock 时；键盘类型为 ANSI / ISO；输入源语言为英语 |
| 42 | `O` | `左 Alt + U` → `O` → `无按键输出` | 按住 Caps Lock 时；键盘类型为 ANSI / ISO；输入源语言为英语 |
| 42 | `U` | `左 Alt + U` → `U` → `无按键输出` | 按住 Caps Lock 时；键盘类型为 ANSI / ISO；输入源语言为英语 |
| 43 | `Shift + A` | `左 Alt + U` → `左 Shift + A` → `无按键输出` | 按住 Caps Lock 时；键盘类型为 ANSI / ISO；输入源语言为英语 |
| 43 | `Shift + O` | `左 Alt + U` → `左 Shift + O` → `无按键输出` | 按住 Caps Lock 时；键盘类型为 ANSI / ISO；输入源语言为英语 |
| 43 | `Shift + U` | `左 Alt + U` → `左 Shift + U` → `无按键输出` | 按住 Caps Lock 时；键盘类型为 ANSI / ISO；输入源语言为英语 |

## durgod

Finder 内 `Del` 发送 `⌘ + ⌫`，`Backspace` 发送 `⌘ + ↑` 打开上一级文件夹。此配置档同时在简单映射和复杂映射里交换左 ⌘ 与左 Alt，连续套用时会抵消左侧交换。右侧交换只出现在复杂映射中。Caps Lock 组合输入依赖英语输入源。

### 简单映射

| 按下 | 输出 |
| --- | --- |
| `左 ⌘` | `左 Alt` |
| `左 Alt` | `左 ⌘` |

### 复杂映射

| 规则 | 按下 | 输出 | 条件 |
| --- | --- | --- | --- |
| 1 | `Caps Lock` | 设置 `caps_lock pressed` = `1`<br>松开：设置 `caps_lock pressed` = `0` | 键盘类型为 ANSI / ISO；输入源语言为英语；允许其他修饰键 |
| 1 | `Caps Lock` | 单按：`无按键输出` | 键盘类型为 ANSI / ISO；输入源语言为英语；允许其他修饰键 |
| 2 | `A` | `左 Alt + U` → `A` → `无按键输出` | 按住 Caps Lock 时；键盘类型为 ANSI / ISO；输入源语言为英语 |
| 2 | `O` | `左 Alt + U` → `O` → `无按键输出` | 按住 Caps Lock 时；键盘类型为 ANSI / ISO；输入源语言为英语 |
| 2 | `U` | `左 Alt + U` → `U` → `无按键输出` | 按住 Caps Lock 时；键盘类型为 ANSI / ISO；输入源语言为英语 |
| 3 | `Shift + A` | `左 Alt + U` → `左 Shift + A` → `无按键输出` | 按住 Caps Lock 时；键盘类型为 ANSI / ISO；输入源语言为英语 |
| 3 | `Shift + O` | `左 Alt + U` → `左 Shift + O` → `无按键输出` | 按住 Caps Lock 时；键盘类型为 ANSI / ISO；输入源语言为英语 |
| 3 | `Shift + U` | `左 Alt + U` → `左 Shift + U` → `无按键输出` | 按住 Caps Lock 时；键盘类型为 ANSI / ISO；输入源语言为英语 |
| 4 | `Ctrl + C` | `左 ⌘ + C` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 4 | `Ctrl + V` | `左 ⌘ + V` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 4 | `Ctrl + X` | `左 ⌘ + X` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 5 | `Ctrl + Z` | `左 ⌘ + Z` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 6 | `Ctrl + Y` | `左 ⌘ + 左 Shift + Z` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 7 | `Ctrl + A` | `左 ⌘ + A` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 8 | `Ctrl + S` | `左 ⌘ + S` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 9 | `Ctrl + N` | `左 ⌘ + N` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 10 | `Ctrl + F` | `左 ⌘ + F` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 10 | `Ctrl + G` | `左 ⌘ + G` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 11 | `Ctrl + W` | `左 ⌘ + W` | 排除 [应用组 7](#app-group-7)；允许其他修饰键 |
| 12 | `Alt + F4` | `左 ⌘ + Q` | 排除 [应用组 10](#app-group-10) |
| 13 | `Home` | `⌘ + ←` | 排除 [应用组 8](#app-group-8) |
| 14 | `Shift + Home` | `⌘ + Shift + ←` | 排除 [应用组 8](#app-group-8) |
| 15 | `Ctrl + Home` | `⌘ + ↑` | 排除 [应用组 8](#app-group-8)；另允许 Shift |
| 16 | `End` | `⌘ + →` | 排除 [应用组 8](#app-group-8) |
| 17 | `Shift + End` | `⌘ + Shift + →` | 排除 [应用组 8](#app-group-8) |
| 18 | `Ctrl + End` | `⌘ + ↓` | 排除 [应用组 8](#app-group-8)；另允许 Shift |
| 19 | `Ctrl + T` | `⌘ + T` | 排除 [应用组 8](#app-group-8)；允许其他修饰键 |
| 20 | `Ctrl + B` | `⌘ + B` | 排除 [应用组 8](#app-group-8)；允许其他修饰键 |
| 21 | `Ctrl + I` | `⌘ + I` | 排除 [应用组 8](#app-group-8)；允许其他修饰键 |
| 22 | `Ctrl + L` | `左 ⌘ + L` | 仅 [应用组 9](#app-group-9)；允许其他修饰键 |
| 23 | `Ctrl + R` | `左 ⌘ + R` | 仅 [应用组 9](#app-group-9)；允许其他修饰键 |
| 24 | `Alt + Tab` | `左 ⌘ + Tab` | 允许其他修饰键 |
| 24 | `Alt + 左 Shift + Tab` | `左 ⌘ + 左 Shift + Tab` | 允许其他修饰键 |
| 25 | `左 ⌘ + Tab` | `左 ⌘ + 左 Alt + 0`（`key_code: 0`） | 允许其他修饰键 |
| 26 | `Ctrl + ←` | `左 Alt + ←` | 排除 [应用组 7](#app-group-7)；另允许 Shift |
| 26 | `Ctrl + →` | `左 Alt + →` | 排除 [应用组 7](#app-group-7)；另允许 Shift |
| 27 | `Ctrl + ↑` | `↑` | 排除 [应用组 11](#app-group-11)；另允许 Shift |
| 27 | `Ctrl + ↓` | `↓` | 排除 [应用组 11](#app-group-11)；另允许 Shift |
| 28 | `⌘ + L` | 运行 `CGSession -suspend` | 允许其他修饰键 |
| 29 | `Ctrl + Esc` | `Launchpad` | 排除 [应用组 10](#app-group-10) |
| 30 | `Ctrl + Shift + Esc` | 打开活动监视器 | 排除 [应用组 10](#app-group-10) |
| 31 | `Enter` | `右 ⌘ + O` | 仅 Finder；允许其他修饰键 |
| 32 | `F2` | `Enter` | 仅 Finder |
| 33 | `Del` | `左 ⌘ + Backspace（⌫）` | 仅 Finder；允许其他修饰键 |
| 34 | `Backspace（⌫）` | `左 ⌘ + ↑` | 仅 Finder |
| 35 | `Ctrl + 鼠标左键` | `⌘ + 鼠标左键` | 允许其他修饰键 |
| 36 | `左 ⌘` | `左 Alt` | 允许其他修饰键 |
| 36 | `左 Alt` | `左 ⌘` | 允许其他修饰键 |
| 37 | `右 ⌘` | `右 Alt` | 允许其他修饰键 |
| 37 | `右 Alt` | `右 ⌘` | 允许其他修饰键 |

## zero

此配置档没有简单映射或复杂映射。

## 应用组

配置使用正则表达式匹配当前应用的 Bundle ID 或应用路径。下表保留原表达式，便于与 EventViewer 看到的值对照。

| 应用组 | Bundle ID 表达式 | 路径表达式 |
| --- | --- | --- |
| <a name="app-group-1"></a>1 | `^org\.virtualbox\.app\.VirtualBoxVM$`<br>`^com\.parallels\.desktop\.console$`<br>`^org\.vmware\.fusion$`<br>`^org\.gnu\.emacs$`<br>`^org\.gnu\.Emacs$`<br>`^com\.jetbrains`<br>`^com\.microsoft\.VSCode`<br>`^com\.vscodium$`<br>`^com\.sublimetext\.3$`<br>`^net\.kovidgoyal\.kitty$`<br>`^com\.ScooterSoftware`<br>`^dev\.zed\.Zed$`<br>`^com\.citrix\.XenAppViewer$`<br>`^com\.microsoft\.rdc\.macos$`<br>`^com\.alacritty$`<br>`^io\.alacritty$`<br>`^co\.zeit\.hyper$`<br>`^com\.googlecode\.iterm2$`<br>`^com\.apple\.Terminal$`<br>`^com\.github\.wez\.wezterm$`<br>`^com\.mitchellh\.ghostty$` | `Chrome Remote Desktop\.app` |
| <a name="app-group-2"></a>2 | `^org\.virtualbox\.app\.VirtualBoxVM$`<br>`^com\.parallels\.desktop\.console$`<br>`^org\.vmware\.fusion$`<br>`^com\.citrix\.XenAppViewer$`<br>`^com\.microsoft\.rdc\.macos$` | `Chrome Remote Desktop\.app` |
| <a name="app-group-3"></a>3 | `^org\.virtualbox\.app\.VirtualBoxVM$`<br>`^com\.parallels\.desktop\.console$`<br>`^org\.vmware\.fusion$`<br>`^org\.gnu\.emacs$`<br>`^org\.gnu\.Emacs$`<br>`^com\.jetbrains`<br>`^com\.microsoft\.VSCode`<br>`^com\.vscodium$`<br>`^com\.sublimetext\.3$`<br>`^net\.kovidgoyal\.kitty$`<br>`^com\.ScooterSoftware`<br>`^dev\.zed\.Zed$`<br>`^com\.citrix\.XenAppViewer$`<br>`^com\.microsoft\.rdc\.macos$` | `Chrome Remote Desktop\.app` |
| <a name="app-group-4"></a>4 | `^com\.alacritty$`<br>`^io\.alacritty$`<br>`^co\.zeit\.hyper$`<br>`^com\.googlecode\.iterm2$`<br>`^com\.apple\.Terminal$`<br>`^com\.github\.wez\.wezterm$`<br>`^com\.mitchellh\.ghostty$` | — |
| <a name="app-group-5"></a>5 | `^com\.google\.chrome$`<br>`^com\.google\.Chrome$`<br>`^org\.mozilla\.firefox$`<br>`^org\.mozilla\.nightly$`<br>`^com\.brave\.Browser$`<br>`^com\.apple\.Safari$` | — |
| <a name="app-group-6"></a>6 | `^com\.google\.Chrome$`<br>`^com\.google\.chrome$` | — |
| <a name="app-group-7"></a>7 | `^com\.microsoft\.rdc$`<br>`^com\.microsoft\.rdc\.mac$`<br>`^com\.microsoft\.rdc\.macos$`<br>`^com\.microsoft\.rdc\.osx\.beta$`<br>`^net\.sf\.cord$`<br>`^com\.thinomenon\.RemoteDesktopConnection$`<br>`^com\.itap-mobile\.qmote$`<br>`^com\.nulana\.remotixmac$`<br>`^com\.p5sys\.jump\.mac\.viewer$`<br>`^com\.p5sys\.jump\.mac\.viewer\.web$`<br>`^com\.teamviewer\.TeamViewer$`<br>`^com\.vmware\.horizon$`<br>`^com\.2X\.Client\.Mac$`<br>`^com\.vmware\.fusion$`<br>`^com\.vmware\.horizon$`<br>`^com\.vmware\.view$`<br>`^com\.parallels\.desktop$`<br>`^com\.parallels\.vm$`<br>`^com\.parallels\.desktop\.console$`<br>`^org\.virtualbox\.app\.VirtualBoxVM$`<br>`^com\.citrix\.XenAppViewer$`<br>`^com\.vmware\.proxyApp\.`<br>`^com\.parallels\.winapp\.`<br>`^org\.macports\.X11$`<br>`^com\.apple\.Terminal$`<br>`^com\.googlecode\.iterm2$`<br>`^co\.zeit\.hyperterm$`<br>`^co\.zeit\.hyper$`<br>`^io\.alacritty$`<br>`^net\.kovidgoyal\.kitty$`<br>`^tv\.parsec\.www$` | — |
| <a name="app-group-8"></a>8 | `^org\.macports\.X11$`<br>`^com\.apple\.Terminal$`<br>`^com\.googlecode\.iterm2$`<br>`^co\.zeit\.hyper$`<br>`^org\.virtualbox\.app\.VirtualBoxVM$`<br>`^com\.microsoft\.rdc\.macos$`<br>`^tv\.parsec\.www$` | — |
| <a name="app-group-9"></a>9 | `^org\.mozilla\.firefox$`<br>`^org\.mozilla\.nightly$`<br>`^com\.microsoft\.Edge`<br>`^com\.google\.Chrome$`<br>`^com\.brave\.Browser$`<br>`^com\.apple\.Safari$` | — |
| <a name="app-group-10"></a>10 | `^com\.microsoft\.rdc$`<br>`^com\.microsoft\.rdc\.mac$`<br>`^com\.microsoft\.rdc\.macos$`<br>`^com\.microsoft\.rdc\.osx\.beta$`<br>`^net\.sf\.cord$`<br>`^com\.thinomenon\.RemoteDesktopConnection$`<br>`^com\.itap-mobile\.qmote$`<br>`^com\.nulana\.remotixmac$`<br>`^com\.p5sys\.jump\.mac\.viewer$`<br>`^com\.p5sys\.jump\.mac\.viewer\.web$`<br>`^com\.teamviewer\.TeamViewer$`<br>`^com\.vmware\.horizon$`<br>`^com\.2X\.Client\.Mac$`<br>`^com\.vmware\.fusion$`<br>`^com\.vmware\.horizon$`<br>`^com\.vmware\.view$`<br>`^com\.parallels\.desktop$`<br>`^com\.parallels\.vm$`<br>`^com\.parallels\.desktop\.console$`<br>`^org\.virtualbox\.app\.VirtualBoxVM$`<br>`^com\.citrix\.XenAppViewer$`<br>`^com\.vmware\.proxyApp\.`<br>`^com\.parallels\.winapp\.`<br>`^tv\.parsec\.www$` | — |
| <a name="app-group-11"></a>11 | `^com\.microsoft\.rdc$`<br>`^com\.microsoft\.rdc\.`<br>`^net\.sf\.cord$`<br>`^com\.thinomenon\.RemoteDesktopConnection$`<br>`^com\.itap-mobile\.qmote$`<br>`^com\.nulana\.remotixmac$`<br>`^com\.p5sys\.jump\.mac\.viewer$`<br>`^com\.p5sys\.jump\.mac\.viewer\.`<br>`^com\.teamviewer\.TeamViewer$`<br>`^com\.vmware\.horizon$`<br>`^com\.2X\.Client\.Mac$`<br>`^com\.vmware\.fusion$`<br>`^com\.vmware\.horizon$`<br>`^com\.vmware\.view$`<br>`^com\.parallels\.desktop$`<br>`^com\.parallels\.vm$`<br>`^com\.parallels\.desktop\.console$`<br>`^org\.virtualbox\.app\.VirtualBoxVM$`<br>`^com\.citrix\.XenAppViewer$`<br>`^com\.vmware\.proxyApp\.`<br>`^com\.parallels\.winapp\.`<br>`^org\.macports\.X11$`<br>`^com\.apple\.Terminal$`<br>`^com\.googlecode\.iterm2$`<br>`^co\.zeit\.hyperterm$`<br>`^co\.zeit\.hyper$`<br>`^io\.alacritty$`<br>`^net\.kovidgoyal\.kitty$`<br>`^tv\.parsec\.www$` | — |
