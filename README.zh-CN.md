<div align="center">

# A6400 Extra-Menu

### Sony α6400 原生 Tab 7 2.0 控制台（V6.0 HANYLM）· 100 MB NF17 胶片仓库 · 实时彩色星芒 · 对焦包围 · 双重曝光 · 5GHz 快传

<p>
  <a href="https://github.com/PCIEARIA/A6400-Extra-Menu/releases/latest"><img src="https://img.shields.io/github/v/release/PCIEARIA/A6400-Extra-Menu?label=Latest&color=f97316&style=flat-square" alt="Latest Release" /></a>
  <a href="https://github.com/PCIEARIA/A6400-Extra-Menu/stargazers"><img src="https://img.shields.io/github/stars/PCIEARIA/A6400-Extra-Menu?color=eab308&style=flat-square" alt="GitHub Stars" /></a>
  <a href="https://github.com/PCIEARIA/A6400-Extra-Menu/releases"><img src="https://img.shields.io/github/downloads/PCIEARIA/A6400-Extra-Menu/total?color=22c55e&style=flat-square" alt="Downloads" /></a>
  <img src="https://img.shields.io/badge/Target-ILCE--6400%20FW%202.00-0ea5e9?style=flat-square" alt="Target A6400" />
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-PolyForm%20NC%201.0-6366f1?style=flat-square" alt="License" /></a>
</p>

<p>
  <a href="README.md">繁體中文</a> &nbsp;·&nbsp; <b>简体中文</b> &nbsp;·&nbsp; <a href="README.en.md">English</a>
</p>

<p>
  <a href="https://github.com/PCIEARIA/A6400-Extra-Menu/releases/latest"><b>📦 下载最新版</b></a> &nbsp;·&nbsp;
  <a href="https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v.lite-1"><b>🪶 V Lite 纯 LUT</b></a> &nbsp;·&nbsp;
  <a href="https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/android-sync-v1.1.0"><b>📱 Android 5GHz 快传</b></a> &nbsp;·&nbsp;
  <a href="https://github.com/PCIEARIA/A6400-Extra-Menu/wiki"><b>📚 官方 Wiki</b></a> &nbsp;·&nbsp;
  <a href="#-社区交流群"><b>💬 QQ 群 1067950967</b></a> &nbsp;·&nbsp;
  <a href="SPONSOR.md"><b>☕ 赞助</b></a>
</p>

<details>
<summary><sub>📂 更多版本、跨机型与实用工具（A6100 / 旧稳版 / 原厂还原包 / macOS Skill / 指南）</sub></summary>
<br />

| 分类 | 链接 |
| :--- | :--- |
| **历史与跨机型版本** | [🛡️ V5.4.5（双批次旧稳版）](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.4.5-universal) · [👆 V5.2.7（最后菜单触控版）](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.2.7-universal) · [📷 A6100 V5.3.2 Universal（S-Log/PP 解锁）](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.3.2-a6100-universal) |
| **实用工具与教程** | [🩺 原厂色彩还原包](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/download/v6.0.0-hanylm/A6400-Factory-Color-Reset-Patch-NoWSL-WSL2.zip) · [🎨 10 款胶片样片](#-内置-10-款胶片模拟全家福对比) · [🎬 录影与安全指南](docs/V5.4.2-录影与安全设置说明.zh-CN.md) · [🍎 macOS AI 一键刷机](skills/macos-install/SKILL.md) · [📖 安装与排错指南](docs/部署與操作規範.md) |

</details>

</div>

> [!IMPORTANT]
> **🚀 最新正式版 [`V6.0-HANYLM (Tab7-2.0-Hany-core-v2)`](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v6.0.0-hanylm)（`package_id: 87cbc6b3f65f6da9`）— 全新 3×2 毛玻璃全触控控制台 · 100 MB NF17 机内仓库 · 实时取景彩色星芒 · 26 键 LUT 搜索！**
> - **🖥️ 全新 Tab 7 2.0 毛玻璃 3×2 全触控控制台 ＋ 繁／简／英三语实时自动切换**：采用 **614 KB 离屏 Shadow Buffer ＋ 32-bit 8-Word 爆发 Blit（`1.1–1.8 ms` 零闪屏）**，触控与按键／拨轮双支持，随相机系统语言即时自动切换免重启。
> - **💾 启用闲置 `nflasha17` 独立 100 MB 机内仓库（只读挂载 `ro`，零挤压 `nflasha10`）**：实机满压通关 **100+ 张机内硬件 LUT ＋ 19 槽独立 Priority-2 自定义快门音**；支持 **免挂载 exFAT / FAT32 SD 卡纯只读导入**（`freekb.elf --stage-sd`），绝不写卡。**2019 早期批次已获社区实机（致谢 `_aedion`）确认 `/dev/nflasha17` 存在且 2019 ISP 套用正常！**
> - **🎨 纯右侧半透明胶片抽屉 ＋ 0ms 原厂 HUD 无损还原 ＋ 26 键 QWERTY 搜索键盘**：拍摄界面水平滑动秒唤（**回看与回看放大 100% 防误触**），实时 ISP 预览、强度滑杆、零像素残留还原原厂图标，内置 26 键搜索秒找百张胶片。
> - **✨ 全球首发实时彩色星芒预览 ＋ 拍后 4/6/8 角光学星芒（`StarBurst`）**：直读 Sony DMM `0x00030700` 未压缩 `640×426 UYVY` 实时 12 FPS 预览原色星芒，拍后自动合成抗锯齿光学星芒（2019＋2021 通用）。
> - **🔭 完整整合历代旗舰功能与深度稳定修复**：**原生对焦包围**、**双重曝光 40% 鬼影（`SIGSTOP` 0% 闲置耗电＋放大防重启）**、**6 滑杆实时屏幕校色**、**电影 10-bit 4:2:2**、**静音快门解锁**、**UI 60fps**、**屏幕 60fps** 与 **5GHz Wi-Fi**；同步修复**影像／回看模式进 MENU 空白 Tab 7（`1/1`）**问题，并将背景 ISP 轮询优化为 `2.5 Hz`（**降低约 85% 后台 `/dev/mem` 开销与待机耗电**）。
> - **🛡️ 反倒卖声明**：本版**100% 免费发布成品安装包**；为防闲鱼／淘宝无良倒卖贩子窃取二改牟利，V6.0 UI 源码暂不公开，界面内嵌「`作者:PCIEARIA`」免费标记，切勿花钱购买！

> [!NOTE]
> **🧭 项目三条发布路线说明（详见 [官方 Wiki](https://github.com/PCIEARIA/A6400-Extra-Menu/wiki)）**
> 1. **`V x.xx`（全功能正式主线，现任 [`v6.0.0-hanylm`](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v6.0.0-hanylm)）**：全新 Tab 7 2.0 毛玻璃控制台＋100 MB `NF17` 仓库＋实时彩色星芒＋对焦包围＋双重曝光＋26 键搜索胶片抽屉＋19 槽快门音＋6 滑杆校色（旧版原生文字列表见 [`v5.6.1-guardfix`](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.6.1-guardfix)）。
> 2. **`V Test`（实验尝鲜分支，现任 [`v.test-2`](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v.test-2)）**：高风险或前沿实验功能试作（Pre-release，如机内纯整数鸟类＋鸟眼 AI）。
> 3. **`V Lite`（纯 LUT 精简线，现任 [`v.lite-1`](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v.lite-1)）**：**只保留与胶片模拟 LUT 相关的功能**（仅 `91 KB`），适合只追求直出胶片色彩与极致纯净的摄影师！

> [!WARNING]
> **⚠️ 2019 批次实机进度提醒**：2019 早期批次已获社区实机确认 `/dev/nflasha17` 存在、毛玻璃控制台与 ISP 2019 胶片套用正常；本版已整合免挂载 exFAT/FAT32 SD 直读导入（`freekb.elf --stage-sd`），欢迎 2019 机友在 Issue 反馈全功能复测结果！BootGuard 双次熔断、拔卡回原厂与 `--rollback` 均完整生效。

> [!TIP]
> **🍎 macOS 用户免 Windows / 免 WSL2**：直接把 [`skills/macos-install/SKILL.md`](skills/macos-install/SKILL.md) 链接丢给你的 AI（Claude Code / Antigravity / Cursor / Codex / Hermes 等），让 AI 帮你全自动拉取最新 Release、装 `libusb`、卸载相机卷并完成刷机与 `--diag` 验收（macOS 实机路径致谢 `@wenxixixi-miao`）。

> [!TIP]
> **🎉 Sony α6100（ILCE-6100 FW 1.00）支持版本已正式升级至 [`V5.3.2-Universal`](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.3.2-a6100-universal)！**
> 全面支持 **2019 与 2021-08-10 双出厂批次自动识别**，并新增 **解锁 S-Log / 图片配置文件（PP）**、全套 Tab 7 模组与拔卡回原厂保护。

> [!CAUTION]
> **严正警告闲鱼 / 淘宝 / 拼多多倒卖商家（严禁盗卖）**
> 本项目 **100% 免费开源**，采用 **PolyForm Noncommercial 1.0.0** 协议，**严禁任何形式的商业倒卖、打包收费、代刷牟利或去除作者署名搬运**！
> - **致消费者**：如果你是在闲鱼或任何平台**花钱买到**本安装包或教程的，**你已被无良倒卖贩子欺骗！请立即申请退款并在平台举报该商家侵权盗卖**；最新版永远只在官方仓库免费发布：https://github.com/PCIEARIA/A6400-Extra-Menu
> - **致倒卖者**：请立即下架所有侵权商品，本项目保留依法追责与公开曝光侵权店铺的权利。

---

## 🖼️ V6.0-HANYLM（Tab7-2.0）全新界面实览

| Tab 7 2.0 3×2 毛玻璃全触控控制台（简体中文 · `NF17 99M`） | 纯右侧半透明胶片抽屉（支持 100+ 张 LUT · 0ms HUD 无损还原） |
| :---: | :---: |
| <img src="docs/images/a6400-v6-console-zh-cn.png" alt="Sony A6400 V6.0 HANYLM Tab 7 2.0 3x2 毛玻璃控制台（简体中文）" width="440"> | <img src="docs/images/a6400-v6-lut-drawer.png" alt="Sony A6400 V6.0 纯右侧半透明胶片抽屉（100 张 LUT＋强度滑杆）" width="440"> |

| 内置 26 键 QWERTY 英文搜索键盘（实时命中直套） | 6 滑杆实时屏幕校色（Apple P3 去绿／暖调电影一键起手） |
| :---: | :---: |
| <img src="docs/images/a6400-v6-lut-search-kb.png" alt="Sony A6400 V6.0 26 键 QWERTY 胶片搜索虚拟键盘" width="440"> | <img src="docs/images/a6400-v6-displaycal-6slider.png" alt="Sony A6400 V6.0 六滑杆实时屏幕校色界面" width="440"> |

<p align="center">
  <em>Sony ILCE-6400 <b>V6.0-HANYLM（Tab7-2.0-Hany-core-v2）</b>：全新 <b>3×2 毛玻璃全触控控制台（繁／简／英三语实时自动切换）</b>、<b>100 MB 独立 <code>NF17</code> 机内仓库（100+ LUT ＋ 19 槽独立快门音 ＋ 免挂载 SD 直读导入）</b>、<b>纯右侧半透明胶片抽屉＋26 键搜索键盘（0ms 原厂 HUD 无损还原、回看放大防误触）</b> 与 <b>全球首发 DMM <code>640×426 UYVY</code> 实时彩色星芒预览＋拍后光学星芒</b>。</em>
</p>

---

## ✨ V5.6.0-FocusBracket 核心亮点（`v5.6.0-focusbracket`）

> **V5.6.0-FocusBracket 更新亮点**（基于 `V5.5.1-Hotfix`）：
> 1. **全新「对焦包围（`FocusBracket`）」原生机身自动步进连拍（2021 实机验证通过）**：直接通过 OSAL `InfraInput (0x7A0020)` 释放实体快门并以 `ObjCamera` 驱动 E 卡口镜头马达逐张推进焦点（完整支持 RAW / JPEG 原图直出）；内置 **风光 5 张 / 微距 40 张 / 自定义参数**（步进 `1–10`、张数 `5–100`、`0 -> +` / `0 -> - -> +`、间隔 `最短–10s`），拍完自动复位（建议设 `MF` 并对准最近前景）。
> 2. **完整整合 `V5.5.1-Hotfix` ＋ `V5.5.0-SELDv1`**：包含 **WBI 休眠关机再开机 LUT 锁死根治修复**、**屏幕右侧左滑直唤原厂透明 LUT 滚轮（`LutSwipe`）**、**佳能级 5 模式机内直出双重曝光＋Live View 40% 同步 VSync 鬼影（AF-C 零闪烁 & EVF 正常）**。
> 3. **完整内置 `V5.4.6-SKer` ＋ `V5.4.5` ＋ `V5.4.4` 全套稳定特性**：**静音快门解锁（`SilentShutterUnlock`）**、**PR #35 / Issue #34 关机原厂 ISP 还原双加固**、**SD `/SOUNDS/` 5 槽免转码 `.wav` 快门音**、**电影 10b 4:2:2（含三语设置教学）**、**拔卡回原厂与 `A6400_OFF` 急停**及 **FastBoot 极速开机**。

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>⚡ UI 60fps 加速 ＋ VPH 机背屏幕 5 档校色</h3>
      <ul>
        <li><b>★ 新增 <code>UI 60fps 加速</code>（<code>PerfFix</code>）</b>：解除 <code>WidgetSystem</code> 30fps 锁定、降低按键连发迟滞并压缩过场与列表滚动动画，翻页更跟手且跨重启记忆。</li>
        <li><b>★ 新增 <code>屏幕校色</code>（<code>DisplayCal</code>）</b>：纯 RAM 写入 CXD90045 VPH 机背屏幕 3×3 CCM（<code>Apple P3 去绿</code> / <code>D65 标准中性</code> / <code>暖调电影屏</code> / <code>户外鲜艳</code> / <code>原厂默认</code>），<b>100% 仅改变机背屏幕预览，绝不影响拍出的 JPG、RAW 或录像成片</b>。</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h3>🎨 自选 LUT 快捷键 ＋ SD 18 格 ＋ 全管线保活</h3>
      <ul>
        <li><b>★ LUT 快捷键自选 ＋ 18 格 SD LUT</b>：可在「载入 SD LUT 包」自由设置 <code>长按 MENU</code>（默认）／<code>长按 C1</code>／<code>长按 C2(删)</code>／<code>长按 AEL</code>／<code>关闭</code> 一键召唤透明 LUT 浮层（<b>重要</b>：改用 <code>C1</code>/<code>C2</code>/<code>AEL</code> 前，请先在相机原厂菜单 → <code>自定义键 (拍摄)</code> 将该键原本功能清空设为<b>「未设置」</b>以免与系统打架）；SD 卡自定义滤镜扩至 <b>18 格</b>（新增「纯SD卡 18格」）。</li>
        <li>延续 <b>5 点全管线 ISP 保活（60 ms）＋ 半按快门自动锁定</b>、10 款内置胶片与 7 槽微调。</li>
      </ul>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>🔊 移植 V4.3 连拍引擎 ＋ 三声快门（<code>0x33/0x34/0x35</code>）</h3>
      <ul>
        <li><b>★ 修复长按连拍只响第一下</b>：融合 <code>KEY_SHUTTER_FULL</code>（<code>0 ms</code> 快速单点极速响应）与 <code>InfraInput(0xa7)</code> 硬件轮询（长按 <code>180 ms</code> 首段后每 <code>95 ms</code> 高频连发），支持 3 组音效实时切换与静音模式。</li>
        <li><b>纯净维持原厂触控</b>：本版已移除第三方菜单触控外挂，完全保留 Sony 原厂触控对焦／追踪／回放缩放（零误触干扰）。</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h3>🛡️ 双版 FW 2.00 通用 ＋ 多重安全防砖</h3>
      <ul>
        <li>自动识别 <b>2019 前期版</b> 与 <b>2021 后期版</b> <code>ILCE-6400</code> FW 2.00，写入硬件 ISP 前执行 Fail-Closed 指纹校验，搭配纯 RAM <code>5GHz Wi-Fi</code> 与 <code>屏幕 60fps</code>。</li>
        <li><b>100% 纯 RAM 运行</b>，绝不修改 <code>/usr</code> 与 <code>WBI1</code>；内置 <code>freekb.elf</code> 空间护盾与 <code>boot.guard</code> 双次开机自动熔断。</li>
        <li>附独立 15 KB <b><a href="https://github.com/PCIEARIA/A6400-Extra-Menu/releases/download/v5.3.0-universal/A6400-Factory-Color-Reset-Patch-NoWSL-WSL2.zip">原厂色彩一键还原包</a></b>，随时彻底恢复 100% 纯净原厂。</li>
      </ul>
    </td>
  </tr>
</table>

---

## 📦 快速下载与安装须知

> [!IMPORTANT]
> **开机自动加载与快捷键必看前提**：
> 1. 相机 **「蓝牙功能 = 开」**（飞行模式 = 关，**无需配对手机**——A6400 须由开机蓝牙子进程触发 `/etc/ld.so.preload`）。
> 2. 相机 **「触控操作 = 开」**，USB 连接设为 **「大容量存储」**、USB LUN 设为 **「多个」**。
> 3. **⚠️ LUT 快捷键重要规则（必看）**：**当某个按键（`C1` / `C2(删)` / `AEL`）设置为 LUT 快捷键时，该按键在相机原厂菜单 → `自定义键 (拍摄)` 内不可设置任何系统功能，必须设为「未设置」**，否则会同时触发系统原功能或导致快捷键异常（默认 **`长按 MENU`** 无需清空自定义键）。
> 4. 安装或回滚完成后，务必 **拔除 USB 线 → 关机 → 拔电池等待 10 秒** 再开机生效。

| 套件版本 | 适用环境 | 说明与下载 |
| :--- | :--- | :--- |
| **V6.0-HANYLM（免 WSL 版，最新正式版）** | Windows 10 / 11（免装 WSL） | 全新 3×2 毛玻璃控制台＋100 MB `NF17` 仓库＋26 键搜索胶片＋实时彩色星芒＋免挂载 SD 导入（2021 满分验收，2019 已证实 `NF17` 可用） 👉 **[下载 Win-NoWSL 版](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/download/v6.0.0-hanylm/A6400-Tab7-LUT-3Sound-Win-NoWSL-V6.0-Final.zip)** |
| **V6.0-HANYLM（WSL2 一键版，最新正式版）** | Windows 10 / 11（推荐 Win11） | 免改 Windows USB 驱动、刷完自动恢复读卡器（2021 满分验收，2019 已证实 `NF17` 可用） 👉 **[下载 WSL2 版](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/download/v6.0.0-hanylm/A6400-Tab7-LUT-3Sound-WSL2-OneClick-V6.0-Final.zip)** |
| **V5.6.1-GuardFix（V5 经典文字列表版）** | ILCE-6400 2019 & 2021 | 偏好传统 Sony 原生文字列表 Tab 7（含对焦包围、双重曝光、右滑 LUT 与 `mlv2` 加固） 👉 **[前往 V5.6.1-GuardFix Release](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.6.1-guardfix)** |
| **V5.4.5-Universal（双批次旧稳版）** | ILCE-6400 2019 & 2021 通用 | 2019 & 2021 双批次长期实测稳定基线（2019 批次求稳推荐优先选用） 👉 **[前往 V5.4.5-Universal Release](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.4.5-universal)** |
| **A6100 V5.3.2 Universal（2019 + 2021 通用）** | **ILCE-6100 FW 1.00（2019 & 2021 双批次）** | 解锁 S-Log / PP + Tab 7 模组 + 双批次自动识别 + 拔卡回原厂（**A6400 勿刷**） 👉 **[前往 A6100 Universal Release](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.3.2-a6100-universal)** |
| **原厂色彩一键还原补丁（15 KB）** | 免 WSL / WSL2 通用 | 若在开启滤镜下回滚导致色彩残留，丢入安装包文件夹一键清零并自毁 👉 **[下载还原包](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/download/v5.6.1-guardfix/A6400-Factory-Color-Reset-Patch-NoWSL-WSL2.zip)** |
| **V4.3 SLEM（独立浮层相册版）** | A6400 / A6100 / A6600 | 2×2 田字格浮层、1.7MP/6MP/12MP 套色相册与双重曝光 👉 **[前往历史 Releases](https://github.com/PCIEARIA/A6400-Extra-Menu/releases)** |

![安装方式一 Win-NoWSL 与 安装方式二 WSL2-OneClick 区别对比](docs/images/a6400-wsl2-vs-nowsl.png)

### ❓ 常见问题图集（FAQ）

![Sony A6400 / A6100 Extra-Menu 常见问题图集](docs/images/a6400-faq.png)

> [!WARNING]
> **电脑兼容性提醒（华为电脑 / 鸿蒙系统）**：
> - **不建议使用华为电脑（Windows 系统）部署**：**不论所有版本（V4.x / V5.x）以及无论是免 WSL（Win-NoWSL）还是 WSL2 安装包**，在华为 Windows 电脑上均可能因未知原因出现连不上相机的情况（例如曾帮机友在华为 Windows 电脑给 A6100 安装 V4.3，排查长达 4 小时，最后靠 AI 重写专属部署脚本才搞定）；建议直接换用其他品牌 Windows / macOS / Linux 电脑进行部署。
> - **华为鸿蒙系统电脑（HarmonyOS PC）完全不支持**，请勿使用。

---

## 🎨 内置 10 款胶片模拟全家福对比

> 采用硬件 ISP 全管线参数（`EC` 曲线 ＋ `3×3` 色彩矩阵 ＋ `FC` 曲线 ＋ `5×9×9 RefAdr0` 3D LUT）呈现：`原厂关闭`、`Portra 400`、`CineStill 800T`、`Fuji Provia`、`Kodak Gold`、`Tri-X 400`、`Classic Chrome`、`Agfa Ultra 100`、`Polaroid 669`、`Fuji Acros`、`Polaroid PX680+`。

![Sony ILCE-6400 内置 10 款胶片模拟全家福对比](docs/images/a6400-10films-family.png)

### 机身直出实拍样片

| 逆光花卉与蓝天（含底片光晕） | 日光卷云与高光柔焦 | V5.5.0-SELDv1 机内原生双重曝光直出（40% 鬼影对位） |
| :---: | :---: | :---: |
| <img src="docs/images/sample-bougainvillea-sky.jpg" alt="Sony A6400 机内套色直出样片：逆光花卉与蓝天" width="280"> | <img src="docs/images/sample-clouds-sunlight.jpg" alt="Sony A6400 机内套色直出样片：日光卷云" width="280"> | <img src="docs/images/sample-double-exposure-v550.jpg" alt="Sony A6400 V5.5.0-SELDv1 机内原生双重曝光直出实拍样片" width="280"> |

---

## 📚 完整技术文档与排错入口

- **[Windows WSL2 全离线一键包 FAQ（docs/WINDOWS-WSL2-FAQ.md）](docs/WINDOWS-WSL2-FAQ.md)** — Win11 `HCS_E_SERVICE_NOT_AVAILABLE`、`DISM /LimitAccess`、`usbipd` 复原读卡器与提权排错。
- **[从源代码构建、部署与操作规范（docs/部署與操作規範.md）](docs/部署與操作規範.md)** — 交叉编译、PMCA 自动部署、`--rollback` / `--diag` 一键救援与第六节完整实战排雷手册。
- **[开发与架构细节（docs/開發與架構細節.md）](docs/開發與架構細節.md)** — 硬件 Cortex-A5（无 NEON）剖析、ABI 与管线设计。
- **[更新日志（CHANGELOG.md）](CHANGELOG.md)** · **[功能状态与限制（docs/功能狀態.md）](docs/功能狀態.md)** · **[社区升级实战笔记（阿杰）](docs/A6400-V3.x升級工作流程與經驗教訓.md)**。

---

## 🕰️ 历史版本演进与外观对照（V0 → V5.5.0-SELDv1）

<details>
<summary><b>点击展开：V0 → V5.5.0-SELDv1 完整版本演进与实机数据</b></summary>

<br>

| 版本 | 重点里程碑与数据 |
| :--- | :--- |
| **[V5.5.0-SELDv1](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.5.0-seldv1)（最新）**<br>`package=8fb83e3586d9e503` | 11 模组 Tab 7：新增 **佳能级原生机身双重曝光（5 模式直出 `1616×1080 Q=92`）＋ 40% 半透明鬼影叠层 ＋ 同步 VSync 翻页挂钩（AF-C 60fps 零闪烁、EVF 正常）**；2021 实机全过验收（⚠️ 2019 早期批次静态对齐尚未实机测试）。 |
| **[V5.4.6-SKer](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.4.6-sker)（双批次稳定基线）**<br>`package=611b0deff6fa9cb4` | 新增 **`SilentShutterUnlock` 静音快门解锁**（解锁 PP / 照片效果 / HDR·DRO / 多帧降噪 / Auto·SCN，保留闪光灯安全灰显）＋ 合入 PR #35 关机原厂 ISP 还原加固 ＋ 三语 10-bit 4:2:2 指南。 |
| **V5.4.4 – V5.4.5 Universal**<br>`cb4c53d1` / `b594a73f` | SD `/SOUNDS/` 5 槽免转码 `.wav` 自定义快门音（统一 Priority=2 零漏响）、过片模式单／连拍门控、FastBoot 极速开机、Issue #34 关机 Hook 保活与防抖锁存热修。 |
| **V5.4.2 Universal**<br>`package=f69d9122ba282cf7` | 新增 `Cine422` 电影 10-bit 4:2:2（4K/1080p 自动联动防绿屏）、拔卡回原厂 ＋ `A6400_OFF` 急停、`SafeReset` 一键安全复位。 |
| **V5.3.0 Universal**<br>`package=0041dbe4309cc1c8` | 纯净 8 模组 Tab 7（维持 Sony 原厂触控）：`UI 60fps 加速`、`DisplayCal` VPH 屏幕 5 档校色、V4.3 连拍三声快门（`180/95ms`）、自选 LUT 快捷键与 18 格 SD LUT、5 点全管线 ISP 保活、5GHz Wi-Fi、`屏幕 60fps`、`boot.guard`，2019/2021 通用。 |
| **[V5.2.7 Universal](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.2.7-universal)（最后支持菜单触控版）**<br>`package=ac3da60cc74f5cf1` | **最后一个内置「菜单全触控（MTF2 v3）」的版本**；含长按 `MENU` 一键召唤透明 LUT、5 点全管线 ISP 保活与半按快门自动锁定、纯 RAM `5GHz Wi-Fi`、`屏幕 60fps` 与关机还原防 `CamShadow`。 |
| **V4.3 SLEM (`hany`)**<br>`With Touch / With no Touch` + `Sound Lite` | 哈苏 2×2 田字格浮层菜单、SD 卡永久「套色相册」（16 槽位 RAM 秒开 + EXIF 自动转正）、双重曝光 1.7MP 防 OOM、开机包 `gzip` 瘦身 52%，并收录 Sound Lite 纯净快门音分支。 |
| **V4.1 – V4.2.1 SLEM** | 100% 保留原厂回看相册（`▶`）＋ `240×160` 零闪屏实时预览、`12MP 超清`、双重曝光与原生 MENU 触控（MTF2）。 |
| **V3.9 SSLF** | `picojpeg.c` 位等价倍速优化（无 NEON，`6MP decode_ms: 249 → 138 ms`）、多组 24 kHz Sony SDS 快门音、`--safe-serial` 与 A6100 支持。 |
| **V3.1 – V3.5.1 Fast SP** | 胶片细节（颗粒 `0–3` / 光晕开关）、`O(1)` 滑动窗口光晕与真半尺度 IDCT；实机 `1.7MP` `5.65~5.95 s`、`6MP` `17.49 s`。 |

</details>

<details>
<summary><b>点击展开：历代实机外观与社区跨机身移植记录（A6100 / A6600 / A7R4A）</b></summary>

<br>

| 版本 / 机身 | 说明与实机画面 |
| :--- | :--- |
| **V4.3 SLEM（2×2 田字格浮层）** | 哈苏瑞士工业风 2×2 田字格、SD 卡永久套色相册与双重曝光。<br><img src="docs/images/a6400-extra-menu-v43-slem.jpg" alt="A6400 V4.3 SLEM" width="440"> |
| **V3.9 SSLF / V3.1 CLite / V3.2 Charo** | 4 列状态 HUD 卡片外观与早期自定义快门音界面。<br><img src="docs/images/a6400-extra-menu-v39-sslf.jpg" alt="V3.9 SSLF" width="215"> <img src="docs/images/a6400-extra-menu-v3-clite.jpg" alt="V3.1 CLite" width="215"> <img src="docs/images/a6400-extra-menu-v32-charo.jpg" alt="V3.2 Charo" width="215"> |
| **V1 Beta / V0 早期原型** | 最早期全屏纯英文按钮与 OSD 触控试验画面。<br><img src="docs/images/a6400-extra-menu-camera.jpg" alt="V1 Beta" width="215"> <img src="docs/images/a6400-extra-menu-v0-early.jpg" alt="V0 Prototype" width="215"> |
| **社区跨机身实机点亮记录** | Sony **α6100**（感谢 ASFC-CYJ）、**α6600**（感谢 子康）、**A7R4A** 移植验证。<br><img src="docs/images/a6100-extra-menu-camera.jpg" alt="Sony a6100" width="215"> <img src="docs/images/a6600-extra-menu-camera.jpg" alt="Sony a6600" width="215"> <img src="docs/images/community-a7r4a-film-menu.jpg" alt="Sony A7R4A" width="215"> |

</details>

---

## 🛠️ 本地测试与源代码编译

**V5.5.0-SELDv1（Tab 7 原生 11 模组）核心源码现已同步开源于 [`v5-tab7/`](v5-tab7/)**（包含 `core_qemu.c`、`double_exp.c`、`dexp_worker.cpp`、`silent_shutter_unlock.c`、`cine422.c`、`safe_reset.c`、`film_sim_tab7.c`、`shutter_sound.c`、`sd_raw_reader.h`、`cube2a6400.py`、色彩还原与打包脚本），无需 Sony 原厂二进制即可通过 Zig 从源码复现编译；主机端测试仅在临时目录运行，**不会连接相机、修改内存或挂载 SD 卡**：

```sh
git clone https://github.com/PCIEARIA/A6400-Extra-Menu.git
cd A6400-Extra-Menu
python3 -m unittest discover -p 'test_*.py' -v
python3 tools/check_public_tree.py

# 从源码完整复现编译 V5.3.0 Tab 7（需 Python 3.10+ 与 zig / pip install ziglang）
sh v5-tab7/tools/build_tab7.sh
```

---

## 💬 社区交流群

欢迎加入官方 QQ 交流群，分享胶片样片、交流自定义 `.cube` LUT、反馈测试进度与安装排错：

- **QQ 交流群号**：`1067950967`
- **入群密码（验证问题答案）**：`PCIE0701`

---

## ☕ 赞助支持与捐赠鸣谢榜

本项目 **100% 免费开源**，不设任何付费解锁限制。如果这个项目让你的老相机焕发新生，欢迎通过 **GitHub Sponsors** 或下方**微信赞赏码**请作者喝杯咖啡，支持后续机身实测与长期维护（赞助方式详见 [SPONSOR.md](SPONSOR.md)）：

> 💖 **特别感谢热心赞助支持者（完整鸣谢榜见 [DONORS.md](DONORS.md)）**：
> **那岸邊浪千疊** · **槿澄** · **995** · **Nuts** · **ing** · **冇錢** · **雲虎** · **達叔** · **溜出來看一眼** · **HYZVT** · **Jovelo** · **艾爾.李斯特.x** · **衝** · **阿傑** · **links Hong** · **fly** · **路漫** · **\*** · **慎独** · **派大超** · **Hong fly** · **alwaysonline** · **无敌毛线团** · **H.** · **Ljw** · **纸短情长。** · **猫 吉-** · **魏** · **C137** · **Kexi\_** · **枫🍁** · **BT** · **读和不读🛵 💭ᯤ³ᴳ⁺** · **附子** · **DaBang** · **梅花** · **匿名人士 × 4** 🙏

<p align="center">
  <a href="https://github.com/sponsors/PCIEARIA"><img src="https://img.shields.io/badge/Sponsor%20%40PCIEARIA-GitHub%20Sponsors-ea4aaa?style=for-the-badge&logo=githubsponsors&logoColor=white" alt="Sponsor @PCIEARIA on GitHub" /></a>
</p>

<p align="center">
  <img src="docs/images/wechat-sponsor.jpg" alt="微信赞赏码" width="210" />
</p>

## 📜 授权与特别致谢

- **授权条款**：本项目新增代码采用 **[PolyForm Noncommercial 1.0.0](LICENSE)**（个人非商业使用完全免费，中文重点见 [授权说明](docs/授權說明.md)）；第三方 MIT / Public Domain 组件（`picojpeg`、`jpge` 等）声明见 [THIRD_PARTY.md](THIRD_PARTY.md)。
- **代码贡献者**：感谢 **[miaodaxia80-droid (@miaodaxia80-droid)](https://github.com/miaodaxia80-droid)**（[Issue #34](https://github.com/PCIEARIA/A6400-Extra-Menu/issues/34) / [PR #35](https://github.com/PCIEARIA/A6400-Extra-Menu/pull/35) 关机原厂 ISP 还原与 `SafeReset` 加固）、**[Merlin218 (@Merlin218)](https://github.com/Merlin218)**（[PR #27](https://github.com/PCIEARIA/A6400-Extra-Menu/pull/27) 修复长按 `C1`/`C2` LUT 快捷键双事件打断与状态机加固）、**[晓风晨语 (@dawnwindyj)](https://github.com/dawnwindyj)**（[PR #25](https://github.com/PCIEARIA/A6400-Extra-Menu/pull/25) Sony ILCE-6100 FW 1.00 Tab 7 移植、长按快捷键防连发修复与 `v5.3.2` S-Log/PP 真机反汇编验证）、**[wenxixixi-miao (@wenxixixi-miao)](https://github.com/wenxixixi-miao)**（[Issue #16](https://github.com/PCIEARIA/A6400-Extra-Menu/issues/16) / [PR #17](https://github.com/PCIEARIA/A6400-Extra-Menu/pull/17) macOS Apple Silicon 免 Windows 部署验证）、**[CloudTiger666 (Even)](https://github.com/CloudTiger666)**（[PR #15](https://github.com/PCIEARIA/A6400-Extra-Menu/pull/15) 永久 SD 套色相册）。
- **特别致谢**：感谢 **那岸邊浪千疊**（A7R4 实机配合适配与大额度捐赠）、**ASFC-CYJ**（α6100 实测与 `--safe-serial`）、**阿杰**（Windows 驱动、升级实战笔记与 `V5.3.0` 2021 机身实测）、**子康**（α6600 实机验证与紫色 Multi 15 针硬件救砖实战）、**杰**（α6400 Tab 7 实机点亮与 2021 `libObj.so` 偏移定位）、**杜**（多版本实机测试反馈）、**links**（`V5.2.6–V5.3.0` 实机排错与快捷键防冲突指南）、**Jovelo**（`V5.3.0` 多轮实机与连拍测试反馈）、**十一**、**2010**、**活死人**（实机点亮、屏幕校色与弹窗视频测试）、**[@lizhijiang](https://github.com/lizhijiang)**（Issue #32/#33 代码审查排错）、**[@ibka512](https://github.com/ibka512)**（Issue #36 打包脚本反馈）以及所有社区贡献者（完整名单见 [ACKNOWLEDGEMENTS.md](ACKNOWLEDGEMENTS.md)）。
- Sony、Kodak、Fujifilm、CineStill 等商标仅用于描述兼容性与色彩模拟风格，本项目与上述公司无官方关联。
