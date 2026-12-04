# macOS 部署入口（tools/mac）

作者的预编译包以 Windows 为主（`a6400_win_deploy.exe` + `wdi-simple.exe` + `*.bat`）。这些只是 Windows 的驱动与交互壳；Mac 上真正干活的是包内的：

- `local-boot-package/`（开机包：`a6400-film-boot-v15.tar` + `bootstrap-local.sh` + `manifest.json`）
- `tools/pmca_deploy_v3_clite.py`（跨平台部署器，只对 `win32` 做 48 字节分块串口写）
- `hook-stub.bin`（全新机身自动 patch 原厂 `libAK8975.so` 用）

本目录把这三个文件包成 macOS 上可双击的入口。

> 想直接照着做：看 [工作流.md](工作流.md)（按顺序执行版，含命令、判据、排错对照）。

## 已验证环境

| 项目 | 值 |
| --- | --- |
| 日期 | 2026-11-29 首次打通（V5.1.4）；**2026-12-04 更新至 V5.3.0** |
| 相机 | ILCE-6400 / FW 2.00 / **2021 出厂批量**（`viewUnified2.so` 11,530,508 B、`libObj.so` 20,862,756 B） |
| 版本 | **V5.3.0 Universal**，`package_id = 0041dbe4309cc1c8`（历史：V5.2.4 / `9b71a07698774b88`、V5.1.4 / `044960e1b159da27`） |
| 电脑 | macOS（Apple Silicon） |
| Python | 3.13.1（venv） |
| 依赖 | `pyusb 1.3.1`、`pycryptodomex 3.24.2`、`tlslite-ng 0.8.2`、`asn1crypto 1.5.1`、`PyYAML 6.0.4` |
| 结果 | V5.1.4 / V5.2.4 / V5.3.0 均部署成功；`--diag` 通过、冷开机第 7 分页「模块 / Mods」正常；`isp_apply` 有实际写入 |

**未验证**：2019 出厂批次在 macOS 上未测；未测 macOS 上「旧版升级」的完整流程（升级需先 `disable_hook` + `A6400/DISABLE` 回原厂再部署）；未测 macOS 上实际执行 `--rollback` 后的原厂状态。

版本变化与升级注意事项见 [docs/更新日志.md](../../docs/更新日志.md)。

## 目录结构

```
tools/mac/            ← 本目录（放进任意文件夹运行即可）
├─ setup.command      创建 venv + clone PMCA-RE + 安装依赖
├─ install.command    部署 package/ 内的版本
├─ diag.command       只读诊断（不改 flash）
├─ rollback.command   回滚原厂
├─ usb-check.command  只读 USB 体检
├─ _run.sh            上面四个入口共用的实作
└─ package/           ← 自行放：解压后的 Windows 免 WSL 包内容
   Sony-PMCA-RE/       ← setup.command 会 clone
   venv/               ← setup.command 会创建
```

## 使用

1. 把本目录整份拷贝到 Mac 上一个文件夹（例如 `~/a6400-mac/`）。
2. 解压作者的 Windows 免 WSL 包，把**内容**放进 `package/`（要能看到 `package/local-boot-package`、`package/tools/pmca_deploy_v3_clite.py`、`package/hook-stub.bin`）。
3. 双击 `setup.command`（第一次可能需要右键 → 打开，绕过 Gatekeeper）。
4. 相机：FW 2.00、蓝牙开、触摸开、USB 连接 = 大容量保存、USB LUN = 多个，插上能传数据的 Micro-USB 线。
5. 双击 `install.command`，输入 Mac 登录密码，等它跑完（5～15 分钟，途中屏幕黑屏属正常，**不要拔线**）。
6. 拔线 → 关机 → 拔电池 10 秒 → 开机 → 等 10 秒 → `MENU` → 最右第 7 分页。

要看是否真的生效，跑 `diag.command`，判据见 [docs/macOS部署实测.md](../../docs/macOS部署实测.md)。

## 为什么要多一步卸载卷

macOS 会把机内 SD 卡自动挂载到 `/Volumes`。PMCA 需要独占 USB，卷还挂着时会出现「找不到设备」或切服务模式逾时。`_run.sh` 会先逐一 `diskutil info`，命中 `Sony` / `ILCE` 且 `Internal: No` 就 `diskutil unmount`（失败再 `force`）。

## 版本注意（V5.3.0）

- V5.3.0 移除了第三方菜单触控外挂（`MenuTouchFull`），**恢复 Sony 原厂触控**（触控对焦 / 触控追踪 / 触控快门、回放双指缩放）；想要旧版「二/三/四级系统菜单全触控」得退回 V5.2.x。
- 新增 LUT 快捷键：默认 `长按 MENU` 召唤原生透明 LUT 浮层；也能改用 `长按 C1 / C2（删除）/ AEL`，但这几个键要先到相机 `自订键(拍摄)` 把原功能设成「未设定」，否则长按会先弹原功能。
- SD 卡自定义 LUT 从 6 格扩到 **18 格**。

## 已知边界

- 回滚同样走 USB；USB 栈坏掉时 Mac 上无法自救，重要拍摄前不要拿它试。
- 旧版升级不是覆盖安装：先在 SD 卡根目录放空文件 `disable_hook` 与 `A6400/DISABLE`，冷开机回原厂状态再部署，完成后删掉两个旗标档。
- 本目录不含任何 Sony 固件／函数库、滤镜数据或个人照片；`package/` 由用户自行从官方 Release 解压。
- 贡献依本项目 PolyForm Noncommercial 1.0.0。
