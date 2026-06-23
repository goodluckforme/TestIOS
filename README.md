# Test — iOS 遥控赛车 App

> 基于 Objective-C 的 iOS 原生应用，纯代码 UI，自动签名部署到真机调试。
> 项目目标：打造一个可通过 iPhone 遥控的赛车控制 App。

---

## 项目概览

| 项目 | 说明 |
|------|------|
| 平台 | iOS 13.0+ |
| 语言 | Objective-C |
| 架构 | UIKit + SceneDelegate + UINavigationController |
| UI 方式 | 纯代码（Masonry Auto Layout），**无 Storyboard / XIB** |
| 签名方式 | Xcode 自动签名（Free Developer Account） |
| Bundle ID | `com.maqi.TestApp` |
| 测试设备 | iPhone 13 — iOS 18.7.1（真机，非模拟器） |

---

## 项目结构

```
Test/
├── Test.xcodeproj/               # Xcode 项目配置
├── Test/                         # 源码目录
│   ├── Info.plist                # App 配置（启动屏、场景配置等）
│   ├── AppDelegate.{h,m}         # 应用代理 — 生命周期管理
│   ├── SceneDelegate.{h,m}       # 场景代理 — 窗口初始化 & 导航根控制器
│   ├── ViewController.{h,m}      # 启动页 — 全屏 Logo + 3秒倒计时
│   ├── ControlViewController.{h,m}# 控制页 — 标题 + 背景图
│   └── DetailViewController.{h,m}# 详情页 — 图片 + 列表展示
├── build_and_run.sh              # 一键编译 & 安装到真机脚本
├── device-setup.md               # 真机调试 & 安装指南
└── README.md                     # 本文件
```

---

## 快速开始

### 前置条件

- macOS 26.5+（Intel Hackintosh）
- Xcode 26.5+
- iPhone（已信任此电脑）
- [ios-deploy](https://github.com/ios-control/ios-deploy)（通过 USB 安装应用）

```bash
# 安装 ios-deploy
brew install ios-deploy

# 验证安装
ios-deploy --version
```

### 一键编译 + 安装

```bash
# 自动检测已连接设备，编译并安装到真机
cd ~/Desktop/Test
./build_and_run.sh

# 或指定设备的 UDID
./build_and_run.sh 00008110-001C315A2141801E
```

### 手动分步操作

```bash
# 1️⃣ 编译（自动签名）
cd ~/Desktop/Test
xcodebuild build \
    -target Test \
    -configuration Debug \
    -destination 'generic/platform=iOS' \
    -allowProvisioningUpdates

# 2️⃣ 安装到真机
ios-deploy --id 00008110-001C315A2141801E \
    --bundle ~/Desktop/Test/build/Debug-iphoneos/Test.app \
    --no-wifi
```

> **注意**：必须使用 `-destination 'generic/platform=iOS'`（Intel Hackintosh 上
> 不指定具体设备类型会报 `Found no destinations for the scheme` 错误）。
> 使用 `-target` 而非 `-scheme`，因为项目使用文件系统同步（File System
> Synchronized）管理源文件，未生成 `.xcscheme` 文件。

---

## 源码说明

### AppDelegate
- 实现 `UIApplicationDelegate` 协议
- 处理 App 启动回调，返回 `SceneDelegate` 作为场景配置

### SceneDelegate
- 初始化 `UIWindow` 并绑定 `UIWindowScene`
- 创建 `UINavigationController`，以 `ViewController` 为根控制器
- 纯代码窗口配置，无 LaunchScreen.storyboard

### ViewController（首页）
- 居中显示一个"跳转到详情页"按钮
- 点击按钮通过 `UINavigationController` push 到 `DetailViewController`

### DetailViewController（详情页）
- 顶部固定高度（250pt）的图片区域（使用 SF Symbols `photo.fill`）
- 下方 `UITableView` 展示 20 行模拟数据
- 遵循 `UITableViewDataSource` 协议

---

## 签名说明

由于使用 **免费 Apple Developer 账号**：

| 项 | 值 |
|---|-----|
| 开发者账号 | `383930056@qq.com` |
| Team ID | `7Q95BB84QN` |
| 证书类型 | `Apple Development: 383930056@qq.com (H8MT78GU7Q)` |
| Provisioning Profile | `iOS Team Provisioning Profile` |
| 有效期 | **7 天**（到期后重新 `./build_and_run.sh` 即可续签） |

> ⚠️ **不要**使用 `CODE_SIGNING_ALLOWED=NO` 编译，否则 iOS 会拒绝安装
> （错误码 `0xe8008014`）。

---

## 常见问题

### ❌ `Found no destinations for the scheme`

**原因**：Intel Hackintosh 上缺少可用的模拟器，或未指定平台。

**解决**：
```bash
xcodebuild build -target Test -configuration Debug \
    -destination 'generic/platform=iOS' \
    -allowProvisioningUpdates
```

### ❌ `ios-deploy` 安装卡住 / 超时

**原因**：USB 通信问题 / 未信任电脑 / Wi-Fi 干扰。

**排查步骤**：
1. 检查设备是否已连接：`xcrun xctrace list devices 2>/dev/null`
2. 手机上确认已点"信任此电脑"
3. macOS 设置 → 隐私与安全性 → USB 配件 → 允许
4. 尝试使用 `--no-wifi` 参数（强制 USB 模式）

### ❌ 编译失败 — 签名错误

**解决**：重新运行 `./build_and_run.sh`，`-allowProvisioningUpdates`
会自动续签 Provisioning Profile。

---

## 开发计划

- [ ] 遥控赛车核心功能（方向盘 UI / 蓝牙 / WiFi 控制）
- [ ] 游戏手柄（MFi / 屏幕触控方向盘）
- [ ] 投屏演示功能
- [ ] 摄像头画面回传

---

## 参考文档

- [真机调试 & 安装指南](./device-setup.md) — 设备连接、信任、签名等详细说明
- [build_and_run.sh](./build_and_run.sh) — 一键编译安装脚本

---

## 使用方法
```bash
./build_and_run.sh 
```

```bash
# log stream
log stream --predicate 'message contains "[摇杆]" or message contains "[灯光]" or message contains "[UDP]"'

```
```bash
ifconfig | grep "inet " | grep -v 127.0.0.1
```


---

## 更新日志

### 2026-06-16

*项目创建*

*项目创建于 2026-06-16 · 作者 maqi*
