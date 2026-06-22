#!/bin/bash
# build_and_run.sh — 编译并安装 Test App 到 iOS 真机
# 用法: ./build_and_run.sh [UDID]

set -e

PROJECT_DIR="$HOME/Desktop/Test"
SCHEME="Test"
CONFIG="Debug"
DEVICE_UDID="${1:-}"
BUILD_LOG="/tmp/test_app_build.log"

echo ""
echo "========== Test App — 编译 & 安装到真机 =========="

# 1. Xcode 环境
echo ""
echo "[1/4] 检查 Xcode..."
CURRENT_DEV_DIR=$(xcode-select -p)
if [[ "$CURRENT_DEV_DIR" == "/Library/Developer/CommandLineTools" ]]; then
    sudo xcode-select -s /Applications/Xcode.app/Contents/Developer
    echo "  -> 已切换到 Xcode.app"
else
    echo "  -> Xcode OK"
fi

# 2. 检测设备
echo ""
echo "[2/4] 检测设备..."
if [[ -z "$DEVICE_UDID" ]]; then
    DEVICE_UDID=$(xcrun xctrace list devices 2>/dev/null | grep -v "Simulator" | grep -v "^==" | grep -v "macOS" | grep -v "^$" | grep -E '\([0-9]+\.[0-9]+' | head -1 | sed -n 's/.*(\([A-F0-9-]*\)).*/\1/p')
    if [[ -z "$DEVICE_UDID" ]]; then
        echo "  !! 未检测到 iOS 设备，请插上 iPhone"
        exit 1
    fi
fi
echo "  -> 设备 UDID: $DEVICE_UDID"

# 3. 编译
echo ""
echo "[3/4] 编译中..."
cd "$PROJECT_DIR"

echo "  运行 xcodebuild（约 1-3 分钟）..."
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
    grep -i "error" "$BUILD_LOG" | head -10
    exit 1
fi

# 4. 安装到设备
echo ""
echo "[4/4] 安装到设备..."
APP_PATH=$(find "$PROJECT_DIR/build/Debug-iphoneos" -name "Test.app" -type d 2>/dev/null | head -1)
if [[ -z "$APP_PATH" ]]; then
    echo "  !! 找不到 Test.app"
    exit 1
fi
echo "  安装包: $APP_PATH"

# 用 ios-deploy 安装
echo "  安装中..."
ios-deploy --id "$DEVICE_UDID" --bundle "$APP_PATH" --no-wifi 2>&1
echo "  -> 安装完成!"

echo ""
echo "============================================"
echo "  Done! 请在手机上打开 Test App"
echo "============================================"
