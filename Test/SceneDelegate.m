//
//  SceneDelegate.m
//  Test
//
//  Created by maqi on 2026/6/18.
//

#import "SceneDelegate.h"
#import "ViewController.h"

@interface SceneDelegate ()

@end

@implementation SceneDelegate

/// 场景即将连接时的回调
///
/// 在此处完成界面树的搭建：
/// 1. 创建 ViewController 作为根控制器
/// 2. 包装到 UINavigationController 中
/// 3. 初始化 UIWindow 并绑定到场景
///
/// - Parameters:
///   - scene: 当前连接的 UIScene 实例
///   - session: 当前场景的会话信息
///   - connectionOptions: 连接选项（可能包含快捷方式、Handoff 等启动来源）
- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session
        options:(UISceneConnectionOptions *)connectionOptions {
    // 将 UIScene 强转为 UIWindowScene
    UIWindowScene *windowScene = (UIWindowScene *)scene;

    // 创建导航栈及根控制器
    ViewController *rootVC = [[ViewController alloc] init];
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:rootVC];

    // 创建并配置窗口
    self.window = [[UIWindow alloc] initWithWindowScene:windowScene];
    self.window.rootViewController = nav;
    [self.window makeKeyAndVisible];
}

/// 场景与 App 断开连接时的回调
///
/// 当场景被系统回收（进入后台后被清理）时触发。
/// 在此处释放该场景持有的资源。
- (void)sceneDidDisconnect:(UIScene *)scene {

}

/// 场景进入活跃状态后的回调
///
/// 场景已在前台展示并可响应用户交互。
/// 适合恢复被暂停的任务、刷新界面状态、重启之前暂停的定时器等。
- (void)sceneDidBecomeActive:(UIScene *)scene {

}

/// 场景即将进入非活跃状态时的回调
///
/// 场景仍在可见状态，但已无法接收触摸事件（如系统弹窗覆盖）。
/// 适合暂停正在进行的游戏、停止动画、降低功耗。
- (void)sceneWillResignActive:(UIScene *)scene {

}

/// 场景即将进入前台时的回调
///
/// 从后台切回前台时触发，在此处恢复用户离开时的界面状态。
- (void)sceneWillEnterForeground:(UIScene *)scene {

}

/// 场景已进入后台时的回调
///
/// 在此处保存用户数据、释放可重建的资源、停止后台运行的任务。
- (void)sceneDidEnterBackground:(UIScene *)scene {

}

@end
