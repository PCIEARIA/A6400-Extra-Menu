#!/bin/bash
# 创建 macOS 部署环境：venv + Sony-PMCA-RE 依赖
set -u
cd "$(dirname "$0")" || exit 1

if [ ! -d Sony-PMCA-RE ]; then
  echo "[1/3] clone Sony-PMCA-RE ..."
  git clone --depth 1 https://github.com/ma1co/Sony-PMCA-RE || exit 1
else
  echo "[1/3] Sony-PMCA-RE 已存在，略过"
fi

echo "[2/3] 创建 venv ..."
python3 -m venv venv || exit 1
echo "[3/3] 安装依赖（win32 专属套件会自动跳过）..."
./venv/bin/pip install --quiet --upgrade pip
./venv/bin/pip install --quiet -r Sony-PMCA-RE/requirements.txt || exit 1

echo
echo "完成。接下来："
echo "  1) 解压作者的 Windows 免 WSL 包，把内容放到 ./package/"
echo "  2) 相机设好大容量保存 + LUN 多、蓝牙开、触摸开，插线"
echo "  3) 双击 install.command"
read -r -p "按 Enter 关闭窗口..." _
