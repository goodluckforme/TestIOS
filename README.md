xcrun simctl list devices available
xcrun simctl runtime list

设备列表为空，要创建一个吗？比如：

    bash
    查看可用的设备类型
    xcrun simctl list devicetypes | grep iPhone

    创建一个 iPhone 16 Pro 模拟器
    xcrun simctl create "iPhone 16 Pro" "iPhone 16 Pro" iOS26.5


```bash

```