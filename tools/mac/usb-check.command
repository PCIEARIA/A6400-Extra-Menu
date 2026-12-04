#!/bin/bash
# 只读 USB 体检：不改相机、不写任何东西
set -u
cd "$(dirname "$0")" || exit 1

echo "=========== 0. macOS 看到的 USB 设备 ==========="
system_profiler SPUSBDataType 2>/dev/null | grep -E "^ {6,}[^ ].*:$|Product ID:|Vendor ID:" | head -60
echo
echo "=========== 1. 找 Sony / ILCE ==========="
system_profiler SPUSBDataType 2>/dev/null | grep -A 6 -i "sony\|ILCE" || echo "  [!] 系统层完全没看到 Sony 设备"
echo
echo "=========== 2. libusb 查 Sony 厂商 ID 0x054C ==========="
PY=./venv/bin/python
[ -x "$PY" ] || PY=python3
"$PY" - <<'EOF'
try:
    import usb.core, usb.util
except Exception as e:
    print("  [!] 没有 pyusb：先跑 ./setup.command", e); raise SystemExit
NAMES = {0x0ca8: "大容量保存 MSC（PMCA 要的就是这个）",
         0x0ca9: "MTP 模式（不对，要改相机的 USB 连接）",
         0x0336: "服务模式 service mode（部署中会短暂出现）"}
try:
    devs = list(usb.core.find(find_all=True, idVendor=0x054C) or [])
except Exception as e:
    print("  查找异常（多半要 sudo）:", e); raise SystemExit
if not devs:
    print("  [!] 一个 Sony 设备都没有 -> 线材 / 相机 USB 模式 / 相机没开机")
for d in devs:
    pid = d.idProduct
    try:
        prod = usb.util.get_string(d, d.iProduct) or ""
    except Exception:
        prod = "(读不到型号名，可能被系统占用或需要 sudo)"
    print("  找到 054c:%04x  %s  产品名: %s" % (pid, NAMES.get(pid, "未知 PID"), prod))
EOF
echo
echo "=========== 3. 被自动挂载的相机卷 ==========="
for v in /Volumes/*; do
  [ -d "$v" ] || continue
  if diskutil info "$v" 2>/dev/null | grep -qi "sony\|ILCE"; then
    echo "  $v  <- 相机卷；_run.sh 会自动卸载"
  fi
done
echo "  （没列出就代表没挂载，正常）"
echo
read -r -p "按 Enter 关闭..." _
