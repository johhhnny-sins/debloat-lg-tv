# LG 电视精简工具 Debloat LG TV：为卡顿的 webOS 电视释放内存，可还原

![手持遥控器，旁边是标题 Debloat LG TV](images/banner.png)

[English](README.md) · **中文** · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Română](README.ro.md)

Debloat LG TV 在 Windows 电脑上运行，为**已 root** 的 LG webOS 电视释放内存。它会关闭留在后台的应用，阻止 LG 自行启动你没有打开的应用，还能卸载你从来不用的应用。LG 的原始设置保存在电视上，用 **Undo.bat** 即可还原。

**实际使用机型：** LG 50QNED80（webOS 25，版本 10.3.2），内存 1.2 GB

<p align="center">
<a href="../../archive/refs/heads/main.zip"><img src="https://img.shields.io/badge/Download_for_Windows_%28ZIP%29-1F5FBF?style=for-the-badge&logo=windows&logoColor=white" alt="Download for Windows (ZIP)" height="46"></a>
&nbsp;
<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="打赏支持" height="46"></a>
</p>

**为什么选它**

- **自动运行**：每天自动关闭留在后台的应用
- **可先模拟**：**Simulate.bat** 会显示将要更改的内容，但不做任何更改
- **Windows 上无需安装**：使用系统自带的 PowerShell 和 SSH

> [!NOTE]
> **早期版本（0.1），只在一台电视上测试过。** 请先运行模拟，并检查应用列表。

![演示: Debloat LG TV](images/demo.gif)

## 测试情况

| 环境 | 结果 |
|---|---|
| LG 50QNED80、webOS 10.3.2、固件 33.31.75，已安装 CleanYourTV | 已测试：模拟、关闭应用、`-Keep`、关闭预加载、卸载一个测试应用、重启后自动运行、还原。在这一次测试中，关闭 YouTube 后可用内存从 229 MB 增加到 249 MB。 |
| 用密码而不是 SSH 密钥登录 | 未测试 |
| 模拟电视 | 自动测试：关闭、保留、预加载和还原 |
| 其他 LG 机型和 webOS 版本 | 未测试。如果电视的响应不符合预期，工具会停止运行。 |
| 未 root 的 LG 电视 | 无法使用 |

## 功能

| 步骤 | 变化 |
|---|---|
| 关闭后台应用 | 留在后台的应用会在 5 到 10 分钟后关闭。屏幕上正在使用的应用、LG 自带应用、Homebrew Channel 和 CleanYourTV 不受影响。屏幕保护程序运行时不会关闭任何应用。 |
| 关闭预加载 | 为了加快打开速度，LG 会自行启动一些应用，例如 Netflix 或 Prime Video。你可以选择停用哪些。停用后，打开时可能要多等几秒。 |
| 卸载应用 | 只卸载你选中的应用，而且电视必须允许卸载它们。 |

本工具不屏蔽广告，也不阻止跟踪。如有需要，请使用 [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS)，两者可以同时使用。

## 前提条件和依赖

| 项目 | 是否必需 | 如何获取 |
|---|---|---|
| **已 root** 的 LG webOS 电视 | 是 | 在 [CanI.RootMy.TV](https://cani.rootmy.tv/) 查询你的机型，再按照 [webosbrew 指南](https://www.webosbrew.org/rooting/)操作。root 本身也有风险。 |
| [Homebrew Channel](https://github.com/webosbrew/webos-homebrew-channel) | 是 | 通常在 root 时一并安装。电视每次开机时由它启动脚本。 |
| 开启 SSH Server | 是 | 在电视上打开 Homebrew Channel → Settings → **SSH Server**，然后重启电视 |
| Windows 10 或 11 | 是 | |
| Windows PowerShell 5.1 和 OpenSSH Client | 是 | Windows 自带。如果没有 `ssh`：设置 → 系统 → 可选功能。 |
| 电视和电脑在同一网络中 | 是 | |
| 互联网连接 | 仅下载时需要 | |

不需要 Python、Node.js、LG 开发者工具或 U 盘。

## 快速开始

![四个步骤：开启 SSH、模拟、开始、还原](images/steps.png)

1. 打开电视，在网络设置中找到它的 IP 地址。
2. 解压整个 ZIP，不要直接在压缩包里运行。
3. 打开 **Simulate.bat**，输入 IP 地址。它只显示可以更改的内容，不会做任何修改。
4. 打开 **Start.bat**，用 `y`（是）或 `n`（否）回答。
5. 如果你会在后台听音乐，当它询问哪些应用要保持打开时，输入该应用的 ID。ID 显示在模拟结果的括号里。

如果 SSH 要求输入密码，而你从未改过，密码就是 `alpine`。之后请设置 [SSH 密钥](#faq)：继续使用默认密码的话，同一网络中的任何人都能控制这台电视。

`Simulate.bat` 的输出示例（有删减）：

![Simulate.bat 列出已打开、预加载和可卸载的应用](images/simulation.png)

## 还原

打开 **Undo.bat**，输入 IP 地址。脚本会从电视上删除，预加载恢复为 LG 的设置。原始设置保存在电视上，所以用哪台电脑都可以还原。

**已卸载的应用不会恢复。** 请从 LG Content Store 重新安装并登录。

如果手边没有电脑，请以 root 身份在电视上运行：

```sh
sh /var/lib/webosbrew/init.d/60-debloat-lg-tv undo
```

## 命令行

```powershell
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Simulate
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -CloseBackground -Preload netflix,amazon
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Status
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Undo
```

- `-CloseBackground`：关闭留在后台的应用
- `-Keep`：需要保持打开的应用 ID，用逗号分隔
- `-Preload`：不允许 LG 自行启动的应用 ID
- `-Remove`：要卸载的应用 ID
- `-Status`：查看脚本是否在运行，以及电视开机后它关闭了哪些应用
- `-Key`：SSH 密钥的路径（不在默认位置时使用）

只要使用前四个参数中的任何一个，脚本就不再提问，只更改你列出的内容。再次运行时，新的选择会加到原有选择上。

## 配合 Claude Code、Codex 或其他命令行 AI 使用

[`AGENTS.md`](AGENTS.md) 告诉 AI 代理如何安全地操作电视。Codex 会自动读取，Claude Code 通过 `CLAUDE.md` 加载。使用其他工具时，请让它先阅读 `AGENTS.md`。

```
git clone https://github.com/johhhnny-sins/debloat-lg-tv
cd debloat-lg-tv
```

在该文件夹中启动工具，然后粘贴：

> 请阅读 AGENTS.md。我的 LG 电视已 root，地址是 192.168.1.50。先运行模拟，说明每个应用的用途，在做任何更改之前先问我。

## 与其他工具对比

| 工具 | 大小 | 主要用途 |
|---|---|---|
| **Debloat LG TV** | **0.6 MB** | 关闭后台应用以释放内存 |
| [own-your-glass 0.8.14](https://github.com/JulioFerrero/own-your-glass) | 1.1 MB | 隐私设置 |
| [lg-debloat 0.3](https://github.com/ChrisTitusTech/lg-debloat) | 6.8 MB | 隐藏广告和推广 |
| [CleanYourTV 1.6.41](https://github.com/lasharor/cleanyourtv-WebOS) | 7.4 MB | 全新主屏幕，关闭广告 |

核对日期：2026 年 12 月 30 日。在一次测试中，可用内存从 229 MB 增加到 249 MB。其他工具在广告和隐私方面功能更多。

## 其他选择

| 工具 | 更适合以下需求 |
|---|---|
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | 全新主屏幕、关闭广告和遥测、内存压缩。它也能关闭预加载。 |
| [lg-debloat](https://github.com/ChrisTitusTech/lg-debloat) | 隐藏广告磁贴、关闭推广和内容识别，支持 Linux |
| [own-your-glass](https://github.com/JulioFerrero/own-your-glass) | 以隐私为先：麦克风、跟踪和授权同意 |

本工具面向内存较小的电视：它会持续关闭你留在后台的应用。

## FAQ

**没有 root 能用吗？** 不能。LG 不允许普通应用关闭其他应用或更改预加载设置。

**会丢失 Netflix 或 YouTube 的观看位置吗？** 应用被关闭后，再次打开会从首个画面开始。你的账号仍保持登录。

**会弄坏电视吗？** 它不修改固件和系统分区，只添加一个脚本，还原时会删除。如果电视出现异常，请运行 **Undo.bat** 并重启电视。

**出现“Cannot connect”怎么办？** 请检查电视是否已打开、IP 地址是否正确，以及 Homebrew Channel 中的 SSH Server 是否已开启。SSH 要在电视重启后才会启动。

**如何用 SSH 密钥代替密码？** 在 PowerShell 中运行 `ssh-keygen`，再把 `.pub` 文件的内容作为新的一行添加到电视上的 `/home/root/.ssh/authorized_keys`。该文件存在时，Homebrew Channel 会停用默认密码。

**某个应用还是会自己启动。** 电视开机时，LG 会重置预加载。脚本会在大约 3 分钟内再次将其关闭，之后每 5 分钟检查一次。如果该应用由 CleanYourTV 管理，请在那里更改。

**固件更新后还有效吗？** 更新可能会清除 root，脚本也会随之消失。Homebrew Channel 提供了阻止更新的选项。在我们运行 webOS 25 的测试电视上，该选项没有覆盖 `nsu.lge.com` 和 `snu-dev.lge.com`，2026 年 12 月电视仍然提示升级到 webOS 26，但没有安装。请保持自动更新关闭，不要接受升级提示。我们还在 `/etc/hosts` 中屏蔽了这两个地址。Homebrew Channel 每次启动都会重新生成该文件，因此每次都要重新添加这些行。我们尚未确认仅靠这一点就能阻止下载。

## 更多免费工具

- [SD Archive](https://github.com/johhhnny-sins/sd-archive/blob/main/README.zh-CN.md): 将 SD 卡复制到两个硬盘并校验每个文件
- [Wedding Auto Exposure](https://github.com/johhhnny-sins/lightroom-wedding-auto-exposure/blob/main/README.zh-CN.md): 在 Lightroom Classic 中批量调整曝光和白平衡，从你自己的修图中学习
- [RAW Cleanup](https://github.com/johhhnny-sins/raw-cleanup/blob/main/README.zh-CN.md): 找出从未导出的 RAW 照片并移到单独的文件夹
- [Photo Archive Shrinker](https://github.com/johhhnny-sins/photo-archive-shrinker/blob/main/README.zh-CN.md): 将已交付的 JPG 照片缩小到约三分之一，可撤销
- [Android Photo Backup](https://github.com/johhhnny-sins/android-photo-backup/blob/main/README.zh-CN.md): 通过 USB 将安卓手机照片复制到电脑并校验
- [Debloat Android](https://github.com/johhhnny-sins/debloat-android/blob/main/README.zh-CN.md): 通过 ADB 停用安卓预装软件，无需 root，可恢复
- [Live Radio Translator](https://github.com/johhhnny-sins/live-radio-translator/blob/main/README.zh-CN.md): 在电脑上把外语广播转成文字，并为 Claude 提供 MCP 服务器
- [WordPress Git Backup](https://github.com/johhhnny-sins/wordpress-git-backup/blob/main/README.zh-CN.md): 用 Git 保存 WordPress 页面和文章的历史记录

## 参与贡献

请提交 [issue](../../issues)，写明电视型号、webOS 和固件版本，以及哪些功能正常、哪些不正常。附上 **Simulate.bat** 的输出会很有帮助。请删去你不想公开的应用，不要发布密码或 SSH 密钥。

有问题或想法？欢迎到 [Discussions](../../discussions) 交流。

## 许可证

[PolyForm Noncommercial 1.0.0](LICENSE)。非商业用途免费。商业用途请先通过 [issue](../../issues) 询问。本项目为独立项目，与 LG、Netflix、Amazon、Google 及 webosbrew 项目均无关联。使用风险由你自行承担。

LG 预加载服务的工作方式参考了 [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS)（MIT）的文档，没有复制任何代码。

横幅中的两张照片来自 Pixabay（[主图](https://pixabay.com/photos/netflix-peliculas-youtube-digital-3733812/)、[竖起大拇指的手](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)），仍适用 [Pixabay 内容许可](https://pixabay.com/service/license-summary/)。
