# Neovim 配置

面向 Lua 和 Python 开发的个人配置。使用 lazy.nvim 管理插件，搭配 Dracula 主题、原生 LSP、blink.cmp 补全和 Conform 格式化。按空格触发 Leader 快捷键。

## 安装与恢复

以下步骤适用于 Linux 和 WSL，已在 Neovim 0.13.0 上验证。首次安装需要联网。

- 使用 Neovim 0.12+、Git、curl、tar、unzip、C 编译器和 tree-sitter CLI 0.26.1+。
- 安装 Python 3 运行脚本，安装 Node.js 和 npm 供 Pyright 使用。
- 安装 ripgrep 以使用全文搜索。推荐使用 Nerd Font 显示图标，并为当前桌面环境配置系统剪贴板工具。
- 在 WSLg 下安装 `wl-clipboard` 后，`"+` 和 `"*` 共用 Windows 剪贴板，普通复制、删除和粘贴也使用它。执行 `:checkhealth vim.provider` 时，剪贴板项应显示 `WSLg (wl-clipboard)`。

新环境可执行以下命令。若已有 `~/.config/nvim`，先备份原配置，或直接在已有仓库中更新。

```sh
git clone https://github.com/fiftyearsold/nvim.git ~/.config/nvim
nvim
```

1. 等待 lazy.nvim 安装插件并在本地生成 `lazy-lock.json`。
2. 打开一个 Lua 或 Python 文件，执行 `:Mason` 查看 Lua Language Server、Pyright、Ruff 和 StyLua 的安装状态。
3. Tree-sitter 在插件安装和更新时构建解析器。已有环境缺少解析器时，执行 `:Lazy build nvim-treesitter`。等后台任务结束后重启 Neovim。

使用 `:Lazy update` 更新插件。Git 忽略 `lazy-lock.json`，无需提交插件版本变更。新环境默认不会复现其他设备的插件版本。如需回退或迁移版本，请提前备份 `lazy-lock.json`，恢复时将备份放回配置根目录，再执行 `:Lazy restore`。Mason 工具和系统依赖单独管理。

## 编辑行为

| 文件类型 | 缩进 | 保存时处理 |
| --- | --- | --- |
| Lua | 2 空格 | StyLua |
| Python | 4 空格 | Ruff 整理导入，再格式化 |
| JSON、YAML | 2 空格 | 跳过自动格式化 |
| 其他 | 默认 4 空格，可由文件类型插件调整 | 跳过自动格式化 |

- Lua 和 Python 在外部格式化工具不可用时回退到 LSP。全局和当前缓冲区的保存格式化开关默认都开启，关闭任意一个即可暂停，手动格式化仍可用。
- 超过 1 MiB 的缓冲区在识别文件类型时停用 Tree-sitter 高亮，保存时跳过自动格式化。Tree-sitter 缩进仅用于 Lua 和 JSON，Python 沿用原生缩进。
- `空格 rp` 仅在 Python 缓冲区生效。先保存文件，再以当前工作目录运行脚本，焦点留在源码窗口。每个标签页复用一个下方终端，上次运行未结束时会提示。运行中关闭终端窗口，脚本会在后台继续，再按 `空格 rp` 重新显示，退出 Neovim 则直接终止脚本。需要交互时切到终端按 `i`，按 `Ctrl+c` 中断脚本。
- 解释器从脚本目录逐级向上查找，到 Git 仓库根目录为止。同一层优先选 `.venv/bin/python`，其次是 `venv/bin/python`，再回退到已激活环境的 `$VIRTUAL_ENV/bin/python` 和系统 `python3`。只在可信项目中运行脚本。
- 命令行补全菜单自动弹出，按 `Tab` / `Shift+Tab` 选择，按 `Enter` 确认选中项，再按一次执行。未选择时按 `Enter` 直接执行已输入的内容。
- `空格 bd`、`空格 bo` 和右键点击标签会保留有未保存修改或程序仍在运行的缓冲区，并给出提示。
- 在 Oil 中删除本地文件后，确认保存会将文件移入回收站。在原目录按 `g\` 查看回收站，将文件移回目标目录即可恢复。回收站内再次删除会永久清除文件。

## 快捷键速查

表中 `SPC` 表示空格，区分大小写。除特别说明外均用于普通模式。

| 按键 | 功能 |
| --- | --- |
| `SPC w` / `SPC q` / `Esc` | 保存 / 退出 / 清除搜索高亮 |
| `Ctrl+h/j/k/l` / `Ctrl+方向键` | 切换窗口 / 调整窗口大小 |
| <code>SPC &#124;</code> / `SPC -` / `SPC x` | 垂直分屏 / 水平分屏 / 关闭窗口 |
| `Shift+h` / `Shift+l` / <code>SPC &#96;</code> | 按标签栏顺序切换到上一个 / 下一个缓冲区 / 上次编辑的缓冲区 |
| `SPC 1…9` / `SPC bb` | 按编号跳转 / 选择缓冲区 |
| `SPC bp` / `SPC bo` / `SPC bd` | 固定或取消固定 / 关闭其他缓冲区 / 关闭当前缓冲区并保留窗口 |
| `-` | 用 Oil 打开上级目录 |
| `SPC ff` / `SPC fg` / `SPC fb` | 查找文件 / 全文搜索 / 查找缓冲区 |
| `SPC fr` / `SPC fh` | 最近文件 / 帮助标签 |
| `gd` / `gD` / `SPC e` | 跳转到定义 / 声明 / 查看诊断详情，需 LSP 已连接 |
| `K` / 插入模式 `Ctrl+s` | 查看悬停文档 / 函数签名，需 LSP 已连接 |
| `SPC cf` | 手动格式化文件或可视模式选区 |
| `SPC uf` / `SPC uF` | 切换全局 / 当前缓冲区的保存格式化 |
| `SPC rp` | 保存并运行当前 Python 脚本 |
| `[h` / `]h` | 上一个 / 下一个 Git 变更块 |
| `SPC hp` / `SPC hs` / `SPC hr` | 预览 / 暂存 / 撤销当前变更块 |
| `SPC hb` / `SPC hd` | 当前行提交详情 / 与暂存区比较 |
| `SPC nh` / `SPC nd` | 查看 / 清除 Noice 消息 |

## 维护与检查

- `init.lua` 设置 Leader 并加载 `lua/config/` 中的选项、全局快捷键、自动命令和插件管理器。
- `lua/plugins/` 按功能组织插件，lazy.nvim 自动导入。插件专属快捷键与插件配置放在一起，文件类型专属行为放在 `after/ftplugin/`。
- 新增语言时，在 `mason.lua` 中指定工具和语言服务器，在 `lsp.lua` 中补充需要的设置。按需添加 Tree-sitter 解析器，并在 `conform.lua` 的 `formatters` 表中登记需要保存格式化的语言。
- `lua/config/autocmds.lua` 管理缩进宽度，`lua/config/buffer.lua` 管理大文件阈值。仓库 Lua 代码遵循 `stylua.toml`。

安装完成后，在仓库根目录运行以下检查。测试在临时文件中验证配置加载、Lua 语法、缩进、快捷键、格式化、Python 运行、缓冲区关闭和大文件处理。

```sh
PATH="${XDG_DATA_HOME:-$HOME/.local/share}/nvim/mason/bin:$PATH" stylua --check init.lua lua after tests
nvim --headless -n -i NONE '+luafile tests/smoke.lua' +qa!
```

在编辑器内执行 `:checkhealth lazy nvim-treesitter blink.cmp` 查看插件状态。打开源文件后可用 `:checkhealth vim.lsp` 查看语言服务，用 `:ConformInfo` 检查格式化工具。当前插件均无需 LuaRocks。
