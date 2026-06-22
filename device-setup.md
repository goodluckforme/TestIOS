# iOS 真机调试 & 安装指南

## 一、检查设备连接

### 1. 查看已连接的 iOS 设备

```bash
# 列出所有设备（排除 Simulator）
xcrun xctrace list devices 2>/dev/null | grep -v "Simulator" | grep -v "^==" | grep -v "macOS" | grep -v "^$"
```

输出示例：
```
maqi的MacBook Pro (61D1A681-6663-5BD1-8E5D-5CB3F190D20B)
LLM (18.7.1) (00008110-001C315A2141801E)
```

### 2. 只获取 UDID

```bash
xcrun xctrace list devices 2>/dev/null | grep -v "Simulator" | grep -v "^==" | grep -v "macOS" | grep -v "^$" | grep -E '\([0-9]+\.[0-9]+' | head -1 | sed -n 's/.*(\([A-F0-9-]*\)).*/\1/p'
```

### 3. 常见问题

| 现象 | 原因 | 解决 |
|------|------|------|
| 没有设备列出 | USB 线没插好 / 驱动问题 | 换线 / 拔插重试 |
| 设备列出来了但安装失败 | 未信任此电脑 | 手机上点"信任" |
| `ios-deploy` 报错 | 未安装 | `brew install ios-deploy` |

---

## 二、安装 App 到真机

### 方法 1：使用 build_and_run.sh（推荐）

```bash
cd ~/Desktop/Test

# 自动检测设备并编译安装
./build_and_run.sh

# 或指定 UDID
./build_and_run.sh 00008110-001C315A2141801E
```

### 方法 2：手动分步

```bash
# 1. 编译（自动签名）
cd ~/Desktop/Test
xcodebuild build \
    -target Test \
    -configuration Debug \
    -destination 'generic/platform=iOS' \
    -allowProvisioningUpdates
```

```bash
# 2. 安装到设备
ios-deploy --id 00008110-001C315A2141801E \
    --bundle ~/Desktop/Test/build/Debug-iphoneos/Test.app \
    --no-wifi
```

### 方法 3：仅编译（不安装，检查是否能编译通过）

```bash
cd ~/Desktop/Test
xcodebuild build \
    -target Test \
    -configuration Debug \
    -destination 'generic/platform=iOS' \
    -allowProvisioningUpdates
```

---

## 三、参数说明

| 参数 | 含义 |
|------|------|
| `-target Test` | 编译目标（用 target 而非 scheme） |
| `-destination 'generic/platform=iOS'` | 目标平台（不指定具体设备） |
| `-allowProvisioningUpdates` | 允许 Xcode 自动申请/更新 Provisioning Profile |
| `ios-deploy --no-wifi` | 通过 USB 而非 Wi-Fi 安装（更快更稳） |

---

## 四、依赖工具

```bash
# ios-deploy（安装 app 到真机的 CLI）
brew install ios-deploy

# 验证安装
ios-deploy --version
```

---

## 五、设备信任流程

第一次连接 iPhone 到 Mac：

1. 插上 USB 线
2. 手机上弹出"要信任此电脑吗？" → 点**信任**
3. 输入手机锁屏密码
4. `xcrun xctrace list devices` 就能看到了

---

## 六、签名说明

项目使用 **Xcode 自动签名（Free Developer Account）**：

- 证书：`Apple Development: 383930056@qq.com (H8MT78GU7Q)`
- Profile：`iOS Team Provisioning Profile`
- Bundle ID：`com.maqi.TestApp`
- 有效期：**7 天**（免费账号限制，到期后重新编译安装即可）

不要使用 `CODE_SIGNING_ALLOWED=NO`，否则 iOS 会拒绝安装（错误 `0xe8008014`）。
