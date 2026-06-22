//
//  main.m
//  Test
//
//  Created by maqi on 2026/6/16.
//

#import <UIKit/UIKit.h>
#import "AppDelegate.h"

/// 应用入口函数
///
/// 创建 UIApplication 实例并启动 RunLoop。
/// - Parameters:
///   - argc: 命令行参数个数
///   - argv: 命令行参数字符串数组
/// - Returns: 应用退出码（正常情况不会返回）
int main(int argc, char * argv[]) {
    @autoreleasepool {
        // 获取 AppDelegate 类名作为应用代理类
        NSString *appDelegateClassName;
        appDelegateClassName = NSStringFromClass([AppDelegate class]);
        return UIApplicationMain(argc, argv, nil, appDelegateClassName);
    }
}
