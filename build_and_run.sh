#!/bin/bash
# ==============================================================================
# build_and_run.sh — 编译并安装 Test App 到 iOS 真机
# ==============================================================================
# 功能:
#   1. 自动切换 Xcode 命令行工具路径（若指向 CommandLineTools 则切回 Xcode.app）
#   2. 自动检测已连接的 iOS 设备（通过 xctrace 获取 UDID）
#   3. 编译项目（xcodebuild build，自动签名）
#   4. 通过 ios-deploy 安装 .app 到真机
#
# 用法:
#   ./build_and_run.sh                # 自动检测设备并安装
#   ./build_and_run.sh <UDID>         # 指定设备 UDID 安装
#
# 依赖:
#   - Xcode 26.5+
#   - ios-deploy (brew install ios-deploy)
#   - iPhone 已连接并信任此电脑
# ==============================================================================

set -e

# ─── 配置 ──────────────────────────────────────────────────────────────────────
PROJECT_DIR="$HOME/Desktop/Test"          # 项目根目录
SCHEME="Test"                             # 编译目标名（target）
CONFIG="Debug"                            # 编译配置
DEVICE_UDID="${1:-}"                      # 设备 UDID（可通过参数传入）
BUILD_LOG="/tmp/test_app_build.log"       # 编译日志路径

echo ""
echo "========== Test App — 编译 & 安装到真机 =========="

# ─── 1. Xcode 环境检查 ──────────────────────────────────────────────────────────
echo ""
echo "[1/4] 检查 Xcode..."
CURRENT_DEV_DIR=$(xcode-select -p)
if [[ "$CURRENT_DEV_DIR" == "/Library/Developer/CommandLineTools" ]]; then
    sudo xcode-select -s /Applications/Xcode.app/Contents/Developer
    echo "  -> 已切换到 Xcode.app"
else
    echo "  -> Xcode OK"
fi

# ─── 2. 检测已连接的 iOS 设备 ─────────────────────────────────────────────────────
echo ""
echo "[2/4] 检测设备..."
if [[ -z "$DEVICE_UDID" ]]; then
    # 从 xctrace 输出中提取第一个真机（非 Simulator、非 macOS）的 UDID
    DEVICE_UDID=$(xcrun xctrace list devices 2>/dev/null \
        | grep -v "Simulator" \
        | grep -v "^==" \
        | grep -v "macOS" \
        | grep -v "^$" \
        | grep -E '\([0-9]+\.[0-9]+' \
        | head -1 \
        | sed -n 's/.*(\([A-F0-9-]*\)).*/\1/p')
    if [[ -z "$DEVICE_UDID" ]]; then
        echo "  !! 未检测到 iOS 设备，请插上 iPhone"
        echo "  !! 检查: (1) USB 线是否连接  (2) 手机上是否点'信任此电脑'"
        exit 1
    fi
fi
echo "  -> 设备 UDID: $DEVICE_UDID"

# ─── 3. 编译 ─────────────────────────────────────────────────────────────────────
echo ""
echo "[3/4] 编译中..."
cd "$PROJECT_DIR"

echo "  运行 xcodebuild（约 1-3 分钟，请耐心等待）..."
xcodebuild build \
    -target "$SCHEME" \
    -configuration "$CONFIG" \
    -destination 'generic/platform=iOS' \
    -allowProvisioningUpdates \
    > "$BUILD_LOG" 2>&1

if grep -q "BUILD SUCCEEDED" "$BUILD_LOG"; then
    echo "  -> 编译成功"
else
    echo "  !! 编译失败，日志: $BUILD_LOG"
    echo ""
    echo "  --- 错误摘要（前 10 条）---"
    grep -i "error" "$BUILD_LOG" | head -10
    exit 1
fi

# ─── 4. 安装到设备 ───────────────────────────────────────────────────────────────
echo ""
echo "[4/4] 安装到设备..."
APP_PATH=$(find "$PROJECT_DIR/build/Debug-iphoneos" -name "Test.app" -type d 2>/dev/null | head -1)
if [[ -z "$APP_PATH" ]]; then
    echo "  !! 找不到 Test.app（编译产物缺失）"
    echo "  !! 检查路径: $PROJECT_DIR/build/Debug-iphoneos/"
    exit 1
fi
echo "  安装包: $APP_PATH"

# 使用 ios-deploy 通过 USB 安装（--no-wifi 避免 Wi-Fi 干扰）
echo "  安装中..."
ios-deploy --id "$DEVICE_UDID" --bundle "$APP_PATH" --no-wifi 2>&1
echo "  -> 安装完成!"

echo ""
echo "============================================"
echo "  Done! 请在手机上打开 Test App"
echo "============================================"
