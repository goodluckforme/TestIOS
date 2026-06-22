//
//  AppDelegate.m
//  Test
//
//  Created by maqi on 2026/6/16.
//

#import "AppDelegate.h"

@interface AppDelegate ()

@end

@implementation AppDelegate

/// 应用启动完成后的回调
///
/// 在此处执行应用级别的初始化工作（如第三方 SDK 注册、全局配置等）。
/// - Parameters:
///   - application: 当前 UIApplication 实例
///   - launchOptions: 启动时的选项字典（可能包含远程推送、URL Scheme 等来源信息）
/// - Returns: YES 表示启动成功
- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    return YES;
}


#pragma mark - UISceneSession Lifecycle

/// 创建新 Scene Session 时的配置回调
///
/// 返回与当前 Scene 角色匹配的 UISceneConfiguration。
/// 由于 Info.plist 中已声明 Default Configuration，此方法可省略，
/// 保留以明确场景配置逻辑。
/// - Parameters:
///   - application: 当前 UIApplication 实例
///   - connectingSceneSession: 正在连接的新 UISceneSession
///   - options: 场景连接选项
/// - Returns: Scene 配置对象
- (UISceneConfiguration *)application:(UIApplication *)application
  configurationForConnectingSceneSession:(UISceneSession *)connectingSceneSession
                                 options:(UISceneConnectionOptions *)options {
    return [[UISceneConfiguration alloc] initWithName:@"Default Configuration"
                                          sessionRole:connectingSceneSession.role];
}

/// 用户丢弃 Scene Session 时的回调
///
/// 在此处释放与该场景相关的资源。
/// 当用户从 App Switcher 中划掉应用时调用。
/// - Parameters:
///   - application:  当前 UIApplication 实例
///   - sceneSessions: 被丢弃的 UISceneSession 集合
- (void)application:(UIApplication *)application didDiscardSceneSessions:(NSSet<UISceneSession *> *)sceneSessions {

}


@end
