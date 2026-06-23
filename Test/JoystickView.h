//
//  JoystickView.h
//  Test
//
//  Created by maqi on 2026/6/22.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// 摇杆方向
typedef NS_ENUM(NSInteger, JoystickDirection) {
    JoystickDirectionCenter,   // 归中
    JoystickDirectionUp,       // 上
    JoystickDirectionDown,     // 下
    JoystickDirectionLeft,     // 左
    JoystickDirectionRight,    // 右
    JoystickDirectionUpLeft,   // 左上
    JoystickDirectionUpRight,  // 右上
    JoystickDirectionDownLeft, // 左下
    JoystickDirectionDownRight,// 右下
};

@class JoystickView;

/// 摇杆事件代理
@protocol JoystickViewDelegate <NSObject>

@optional

/// 摇杆位置变化回调
/// - Parameters:
///   - joystick: 摇杆视图
///   - x: 水平偏移量 (-1.0 ~ 1.0)
///   - y: 垂直偏移量 (-1.0 ~ 1.0)
///   - direction: 当前方向枚举
- (void)joystickView:(JoystickView *)joystick
           didUpdateX:(CGFloat)x
                    y:(CGFloat)y
            direction:(JoystickDirection)direction;

/// 摇杆回到中心（手指抬起）
- (void)joystickDidReturnToCenter:(JoystickView *)joystick;

@end

/// 自定义双轴摇杆控件
///
/// 支持触摸拖拽操作，输出 x/y 轴偏移量及方向。
/// 松手后自动回中。
@interface JoystickView : UIView

/// 事件代理
@property (nonatomic, weak) id<JoystickViewDelegate> delegate;

/// 外圈（轨道）颜色
@property (nonatomic, strong) UIColor *trackColor;

/// 内圈（摇杆头）颜色
@property (nonatomic, strong) UIColor *knobColor;

/// 当前 x 轴偏移量 (-1.0 ~ 1.0)
@property (nonatomic, assign, readonly) CGFloat currentX;

/// 当前 y 轴偏移量 (-1.0 ~ 1.0)
@property (nonatomic, assign, readonly) CGFloat currentY;

@end

NS_ASSUME_NONNULL_END
