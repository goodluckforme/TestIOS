//
//  SceneDelegate.h
//  Test
//
//  Created by maqi on 2026/6/16.
//

#import <UIKit/UIKit.h>

/// 场景代理
///
/// 负责单个 UIWindowScene 的窗口管理与界面初始化。
/// 在 iOS 13+ 的多窗口场景架构中替代旧版 AppDelegate 的窗口职责。
@interface SceneDelegate : UIResponder <UIWindowSceneDelegate>

/// 当前场景关联的主窗口
@property (strong, nonatomic) UIWindow *window;

@end

	
