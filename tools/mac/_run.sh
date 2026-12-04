#!/bin/bash
# A6400 Extra-Menu — macOS 部署入口（install / diag / rollback）
#
# 供「作者只发 Windows 免 WSL 包」的情况使用：Mac 上真正干活的是
#   package/tools/pmca_deploy_v3_clite.py + package/local-boot-package
#   （*.exe / wdi-simple.exe / libusb0.dll / *.bat 都是 Windows 驱动壳，Mac 不需要）
#
# 预期目录结构（与本目录同层）：
#   ./_run.sh                 本脚本
#   ./Sony-PMCA-RE/           git clone https://github.com/ma1co/Sony-PMCA-RE
#   ./venv/                   setup.command 创建；内含 PMCA-RE 依赖
#   ./package/                解压 Windows 包后的内容（含 local-boot-package、tools、hook-stub.bin）
#
# 用法： ./_run.sh install | diag | rollback
# 授权：贡献依本项目 PolyForm Noncommercial 1.0.0（见 repo LICENSE）
set -u
cd "$(dirname "$0")" || exit 1

LOG="$PWD/last-run.log"
: > "$LOG"
exec > >(tee -a "$LOG") 2>&1
echo "[log] $LOG"

ACTION="${1:-}"
PKG="${PKG_DIR:-package}"
PMCA="${PMCA_DIR:-Sony-PMCA-RE}"
DEPLOY="$PKG/tools/pmca_deploy_v3_clite.py"
HOOK="$PKG/hook-stub.bin"
PY="${PYTHON:-./venv/bin/python}"

need_file() { [ -e "$1" ] || { echo "[错误] 缺少 $1 — 请确认 $2"; exit 1; }; }
need_file "$PY"          "先运行 ./setup.command 创建 venv"
need_file "$DEPLOY"      "package/ 应为解压后的 Windows 免 WSL 包内容"
need_file "$PKG/local-boot-package" "package/ 内应含 local-boot-package"
need_file "$PMCA"        "先 git clone Sony-PMCA-RE 到本目录"

echo "=============================================================="
echo "  Sony A6400 Extra-Menu  •  action: $ACTION"
echo "=============================================================="
echo
echo "【刷机前确认，缺一不可】"
echo "  1. 相机固件必须是 2.00"
echo "  2. 相机「蓝牙功能 = 开」（飞行模式 = 关，不需配对手机）"
echo "  3. 相机「触摸操作 = 开」"
echo "  4. MENU → 设置4 → USB 连接 = 大容量保存，USB LUN = 多个"
echo "  5. 相机开机 → 用可传数据的 Micro-USB 线连 Mac → 等 8 秒"
echo
read -r -p "都确认好了，按 Enter 继续（取消请 Ctrl+C）..." _
trap 'echo; echo "[中断] 部署被终止，相机可能未完成安装"' INT

echo
echo "================ 接下来 5~15 分钟不要动它 ================"
echo " · 相机 LCD 会黑屏、甚至像断电 —— 这是正常切服务模式，别拔线"
echo " · 终端会长时间停在上传那一行 —— 开机包要拆成上千条命令慢慢灌"
echo " · 只有看到「成功（exit=0）」或「失败（exit=xx）」才算结束"
echo "=========================================================="

# macOS 会把机内 SD 卡自动挂载成磁盘，PMCA 需要独占 USB，先卸载卷
echo
echo "[1/2] 检查是否有相机卷被自动挂载..."
if command -v diskutil >/dev/null; then
  for vol in /Volumes/*; do
    [ -d "$vol" ] || continue
    info=$(diskutil info "$vol" 2>/dev/null) || continue
    case "$info" in
      *Sony*|*SONY*|*ILCE*)
        if echo "$info" | grep -q "Internal: *No"; then
          echo "      卸载卷: $vol"
          diskutil unmount "$vol" >/dev/null 2>&1 || diskutil unmount force "$vol" >/dev/null 2>&1
        fi
        ;;
    esac
  done
fi
echo "      完成"

# 退出会抢 USB 的 App
osascript -e 'tell application "Photos" to quit' >/dev/null 2>&1 || true
osascript -e 'tell application "Image Capture" to quit' >/dev/null 2>&1 || true

echo
echo "[2/2] 需要管理员权限访问 USB（会要求输入 Mac 登录密码，输入时不显示）"
RC=1
case "$ACTION" in
  install)
    sudo "$PY" "$DEPLOY" "$PKG/local-boot-package" \
         --pmca-dir "$PMCA" --auto-hook-stub "$HOOK" --safe-serial
    RC=$?
    ;;
  diag)
    sudo "$PY" "$DEPLOY" --diag --pmca-dir "$PMCA"
    RC=$?
    ;;
  rollback)
    sudo "$PY" "$DEPLOY" --rollback --pmca-dir "$PMCA"
    RC=$?
    ;;
  *)
    echo "未知动作: $ACTION（可用 install / diag / rollback）"; RC=2
    ;;
esac

echo
echo "=============================================================="
if [ "$RC" -eq 0 ]; then
  echo "  成功（exit=0）"
  if [ "$ACTION" = "install" ]; then
    cat <<'EOF'
  接下来：拔 USB → 相机关机 → 拔电池等 10 秒 → 装回开机
          → 按 MENU → 最右第 7 分页「模块 / Mods」
          ※ 拍照/录像前把 PP=关、相片效果=关、风格设置=标准
EOF
  fi
else
  echo "  失败（exit=${RC}）—— 把上面最后 15 行输出附到 issue 里"
fi
echo "=============================================================="
echo
read -r -p "按 Enter 关闭窗口..." _
exit "$RC"
