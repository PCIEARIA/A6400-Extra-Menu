# macOS 部署实测（2026-11-29 首次 · 2026-12-02 更新至 V5.2.4）

> 硬件结果，非仿真。相机：ILCE-6400，FW 2.00，**2021 出厂批量**。版本 V5.1.4 Universal（`package_id = 044960e1b159da27`）。
> 宿主机 macOS（Apple Silicon），未使用 Windows、Zadig、WSL2 或虚拟机。
> 对应入口脚本：[tools/mac/](../tools/mac/README.md)。

## 1. 动机

发布的预编译包以 Windows 为主。但包内真正运行部署的三个文件（`local-boot-package/`、`tools/pmca_deploy_v3_clite.py`、`hook-stub.bin`）本身是跨平台的：部署器只把「串口写」在 `win32` 上切成 48 字节分块，其余逻辑与操作系统无关；Sony-PMCA-RE 本身也有 `darwin` 分支。因此在 macOS 上以 Python 直接调用部署器即可，Windows 的 `exe` / `bat` / `wdi-simple.exe` 不需要。

## 2. 环境

| 项目 | 值 |
| --- | --- |
| 相机 | ILCE-6400 / FW 2.00 / 2021 批量 |
| 内核 | `Linux 3.0.27_nl-rt106+ #1 SMP PREEMPT RT Tue Aug 10 13:03:39 JST 2021 armv7l GNU/Linux` |
| 电脑 | macOS（Apple Silicon） |
| Python | 3.13.1（`venv`） |
| 依赖 | `pyusb 1.3.1`、`pycryptodomex 3.24.2`、`tlslite-ng 0.8.2`、`asn1crypto 1.5.1`、`PyYAML 6.0.4`（`win32` 专属依赖自动跳过） |
| 相机设置 | 大容量保存 + USB LUN「多个」、蓝牙功能开（飞航关）、触摸操作开 |

## 3. 步骤

1. 解压官方 Release 的 Windows 免 WSL 包，只取 `local-boot-package/`、`tools/`、`hook-stub.bin`。
2. `git clone https://github.com/ma1co/Sony-PMCA-RE`
3. `python3 -m venv venv && ./venv/bin/pip install -r Sony-PMCA-RE/requirements.txt`
4. 卸载 macOS 自动挂载的相机卷（见 §5）。
5. 部署：

```bash
sudo ./venv/bin/python package/tools/pmca_deploy_v3_clite.py package/local-boot-package \
     --pmca-dir Sony-PMCA-RE --auto-hook-stub package/hook-stub.bin --safe-serial
```

6. 验收：`--diag`；退路：`--rollback`。
7. 拔线 → 关机 → 拔电池 10 秒 → 开机 → 等 10 秒 → `MENU` → 最右第 7 分页。

## 4. diag 判据与实测值

```text
TAB7_MLV2_BOOT_BEGIN package=044960e1b159da27 pid=702
TAB7_MLV2_VU sz=11530508
TAB7_MLV2_LIBOBJ rev=2021 sz=20862756
TAB7_MLV2_IM_READY pid=149 rem=120
TAB7_MLV2_BOOT_GUARD_ARMED try=1 free_kb=9999
STATE hooks=stock v1_build=-1 shim=zero
MLV2_RESULT=0 changed=0
INSTALLED shim=05662800..05662d0c hooks=05662c1d,05662c6d,05662c7d
MLV2_RESULT=0 changed=1
TAB7_MLV2_INSTALLED pid=149
TAB7_MLV2_BOOT_GUARD_OK pid=149
TAB7_MLV2_BOOT_OK package=044960e1b159da27 rev=2021

isp_fc_pa 03e8f154
ok_lock 00000001
isp_apply 010111b0
isp_fc_pa 03e8f154
ok_lock 00000004
isp_apply 040111c2
```

（以上为模块自身输出的遥测行，非内存转储；已无序号、IP、帐号或个人数据。）

判读：

- `VU sz=11530508` 对应 2021 批量（2019 为 `11530552`），`LIBOBJ rev=2021 sz=20862756` 相互吻合。
- `TAB7_MLV2_INSTALLED` → `TAB7_MLV2_BOOT_GUARD_OK` → `TAB7_MLV2_BOOT_OK` 三段齐全：挂钩挂上且通过开机自检。
- `isp_apply` 出现两种不同数值、`isp_fc_pa` 保持不变：切换 LUT 时硬件 ISP 参数确实被重写。这一条比「第 7 分页打得开」更能证明滤镜生效。
- `/etc/ld.so.preload` 单行 23 bytes；`BOOT_GUARD_ARMED free_kb=9999`（`/tmp` 与 `/etc` 共用 `nflasha10`）空间宽裕。

## 5. macOS 特有的三个坑

1. 机内 SD 卡会被自动挂载到 `/Volumes`，PMCA 需要独占 USB → 部署前 `diskutil unmount`（失败再 `force`）。
2. 「照片」与「图像捕捉」会抢 USB，先退出。
3. 看不到设备时按 PID 判断：`0x0ca8` = 大容量保存（正确）、`0x0ca9` = MTP（相机设置错）、`0x0336` = 服务模式（部署中短暂出现）。

## 6. 未验证 / 边界

- 2019 出厂批量未在 macOS 实测。
- 未测 macOS 上从旧版升级（升级需先以 `disable_hook` + `A6400/DISABLE` 冷开机回原厂）。
- 未测在 macOS 上运行 `--rollback` 后的原厂状态（脚本具备该功能，但本次未实际跑）。
- 回滚与安装共用同一条 USB 信道。


## 7. 2026-12-02：更新到 V5.2.4

同一台相机（2021 批次 / FW 2.00）、同一台 Mac、同一套脚本，只把 `package/` 换成 V5.2.4 后重新部署：

```text
Uploading 134838 B (1499 chunks)...
Verified up.b64: 1499 lines / 181283 B
V3_CLITE_DEPLOY_OK package=9b71a07698774b88 version=Tab7-NativeLUT-3Sound-L3Touch-V5.2.4-Universal
Done
```

- `package_id = 9b71a07698774b88`，`boot_tar_bytes = 130,119`，`boot_tar_sha256 = 9b71a076…be1835`
- 安装包 `A6400-Tab7-LUT-3Sound-Win-NoWSL-V5.2.4.zip`，24,292,753 B，SHA-256 `ed7809335a36aa2c5591cdead0cc85d6b91435770a1fbc53410b2f1aabb4b136`
- macOS 侧流程没有任何变化：仍然先 `diskutil unmount`，仍然 `--auto-hook-stub --safe-serial`，仍然 5–15 分钟

V5.2.4 修的是「关机重启后选原厂关闭仍带滤镜」：Sony 关机时会把改过的 `COLOR_A0/A1/B2` 和 `CC_TUNING` 写进 `CamShadow` 备份，旧版开机快照会把这当原厂值。若升级前已经被污染过，用同版本附带 15 KB 的 `A6400-Factory-Color-Reset-Patch-NoWSL-WSL2.zip`（`package_id = 6174474950d405d4`）刷一次再正常开关机一次即可还原。


## 8. 2026-12-04：更新到 V5.3.0

同一台机器（2021 批次 / FW 2.00 / Apple Silicon Mac），同一套脚本，替换 `package/` 后重新部署：

```text
Verified up.b64: 1525 lines / 184441 B
V3_CLITE_DEPLOY_OK package=0041dbe4309cc1c8 version=Tab7-NativeLUT-Burst3Sound-Perf60-VphCal-Hotkeys18-V5next-Universal
Done
```

- `package_id = 0041dbe4309cc1c8`，`boot_tar_bytes = 132,428`
- 安装包 `A6400-Tab7-LUT-3Sound-Win-NoWSL-V5.3.0.zip`，24,295,640 B，SHA-256 `a528eb4a7f495359562d253c56f35037b018653231e5395eeccba100b9f9cb39`
- macOS 流程仍然零变化：`diskutil unmount` → `--auto-hook-stub --safe-serial` → 拔电池冷启动
- 行为变化：V5.3.0 移除了第三方菜单触控外挂，恢复 Sony 原厂触控；新增 UI 60 fps、机背屏校色（只影响预览）、LUT 快捷键与 18 格 SD LUT
