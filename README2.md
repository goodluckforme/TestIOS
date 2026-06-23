```bash
ls /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/DeviceSupport/ 2>&1 | head -20
```
```bash
# 查看 xcodebuild 有没有 --list 可下载版本
xcodebuild -downloadPlatform iOS -buildVersion 2>&1 | head -5 | grep "Available versions"
```


```bash
xcrun --sdk iphoneos --show-sdk-path
```


```bash  
# 查看可用设备类型
xcrun simctl list devicetypes | grep iPhone
```

```bash
# 下载指定版本
xcodebuild -downloadPlatform iOS


```
```bash
# 查看已下载版本
xcrun simctl runtime list
```

```bash
# 查看已下载版本
xcodebuild -list -sdk iphonesimulator
```

