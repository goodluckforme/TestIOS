//
//  ControlViewController.m
//  Test
//
//  Created by maqi on 2026/6/22.
//

#import "ControlViewController.h"
#import "JoystickView.h"
#import "UDPSender.h"

/// UDP 目标 IP（可根据实际接收端修改）
static NSString *const kUDPIP = @"10.10.27.86";
/// UDP 目标端口
static const uint16_t kUDPPort = 10001;

@interface ControlViewController () <JoystickViewDelegate>

/// 页面标题标签
@property (nonatomic, strong) UILabel *titleLabel;

/// 全屏背景图片
@property (nonatomic, strong) UIImageView *backgroundImageView;

/// 摇杆控件
@property (nonatomic, strong) JoystickView *joystickView;
/// 坐标数据显示标签
@property (nonatomic, strong) UILabel *dataLabel;

/// 开关灯按钮
@property (nonatomic, strong) UIButton *lightButton;

/// 灯是否开启
@property (nonatomic, assign, getter=isLightOn) BOOL lightOn;

/// UDP 发送器
@property (nonatomic, strong) UDPSender *udpSender;

@end

@implementation ControlViewController

#pragma mark - Lifecycle

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor = [UIColor darkGrayColor];

    [self setupBackground];
    [self setupTitleLabel];
    [self setupJoystick];
    [self setupDataLabel];
    [self setupLightButton];

    // 初始化 UDP
    self.udpSender = [[UDPSender alloc] initWithIP:kUDPIP port:kUDPPort];
}

#pragma mark - UI Setup

/// 配置全屏背景图片
- (void)setupBackground {
    self.backgroundImageView = [[UIImageView alloc] init];
    self.backgroundImageView.translatesAutoresizingMaskIntoConstraints = NO;
    self.backgroundImageView.contentMode = UIViewContentModeScaleAspectFill;
    self.backgroundImageView.clipsToBounds = YES;

    UIImage *image = [UIImage imageNamed:@"splash_logo"];
    self.backgroundImageView.image = image;
    self.backgroundImageView.alpha = 0.15;

    [self.view addSubview:self.backgroundImageView];

    [NSLayoutConstraint activateConstraints:@[
        [self.backgroundImageView.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.backgroundImageView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.backgroundImageView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.backgroundImageView.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
    ]];
}

/// 配置页面标题
- (void)setupTitleLabel {
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.titleLabel.text = @"遥控赛车";
    self.titleLabel.font = [UIFont systemFontOfSize:28 weight:UIFontWeightBold];
    self.titleLabel.textColor = [UIColor whiteColor];
    self.titleLabel.textAlignment = NSTextAlignmentCenter;

    [self.view addSubview:self.titleLabel];

    [NSLayoutConstraint activateConstraints:@[
        [self.titleLabel.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.titleLabel.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor
                                                 constant:30],
    ]];
}

/// 配置摇杆控件
- (void)setupJoystick {
    self.joystickView = [[JoystickView alloc] init];
    self.joystickView.translatesAutoresizingMaskIntoConstraints = NO;
    self.joystickView.delegate = self;

    [self.view addSubview:self.joystickView];

    [NSLayoutConstraint activateConstraints:@[
        [self.joystickView.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.joystickView.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [self.joystickView.widthAnchor constraintEqualToConstant:200],
        [self.joystickView.heightAnchor constraintEqualToConstant:200],
    ]];
}

/// 配置坐标数据显示
- (void)setupDataLabel {
    self.dataLabel = [[UILabel alloc] init];
    self.dataLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.dataLabel.text = @"x: 0.00  y: 0.00  归中";
    self.dataLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightMedium];
    self.dataLabel.textColor = [UIColor whiteColor];
    self.dataLabel.textAlignment = NSTextAlignmentCenter;
    self.dataLabel.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.5];
    self.dataLabel.layer.cornerRadius = 8;
    self.dataLabel.clipsToBounds = YES;

    [self.view addSubview:self.dataLabel];

    [NSLayoutConstraint activateConstraints:@[
        [self.dataLabel.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.dataLabel.topAnchor constraintEqualToAnchor:self.joystickView.bottomAnchor
                                                 constant:30],
        [self.dataLabel.widthAnchor constraintGreaterThanOrEqualToConstant:200],
        [self.dataLabel.heightAnchor constraintEqualToConstant:36],
    ]];
}

/// 配置开关灯按钮
- (void)setupLightButton {
    self.lightOn = NO;

    self.lightButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.lightButton.translatesAutoresizingMaskIntoConstraints = NO;
    [self.lightButton setTitle:@"💡 开灯" forState:UIControlStateNormal];
    self.lightButton.titleLabel.font = [UIFont systemFontOfSize:18 weight:UIFontWeightSemibold];
    [self.lightButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.lightButton.backgroundColor = [[UIColor systemBlueColor] colorWithAlphaComponent:0.6];
    self.lightButton.layer.cornerRadius = 12;
    self.lightButton.clipsToBounds = YES;
    [self.lightButton addTarget:self
                         action:@selector(lightTapped)
               forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:self.lightButton];

    [NSLayoutConstraint activateConstraints:@[
        [self.lightButton.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.lightButton.topAnchor constraintEqualToAnchor:self.dataLabel.bottomAnchor
                                                   constant:20],
        [self.lightButton.widthAnchor constraintEqualToConstant:120],
        [self.lightButton.heightAnchor constraintEqualToConstant:44],
    ]];
}

/// 开关灯按钮点击响应
- (void)lightTapped {
    self.lightOn = !self.lightOn;

    if (self.lightOn) {
        [self.lightButton setTitle:@"💡 关灯" forState:UIControlStateNormal];
        self.lightButton.backgroundColor = [[UIColor systemYellowColor] colorWithAlphaComponent:0.7];
        [self.lightButton setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
        NSLog(@"[灯光] 开灯");
        [self.udpSender send:@"LT:1"];
    } else {
        [self.lightButton setTitle:@"💡 开灯" forState:UIControlStateNormal];
        self.lightButton.backgroundColor = [[UIColor systemBlueColor] colorWithAlphaComponent:0.6];
        [self.lightButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        NSLog(@"[灯光] 关灯");
        [self.udpSender send:@"LT:0"];
    }
}

#pragma mark - JoystickViewDelegate

/// 摇杆位置变化 — 更新界面、打印日志、发送 UDP
- (void)joystickView:(JoystickView *)joystick
           didUpdateX:(CGFloat)x
                    y:(CGFloat)y
            direction:(JoystickDirection)direction {
    NSString *dirStr = [self stringFromDirection:direction];
    self.dataLabel.text = [NSString stringWithFormat:@"x: %.2f  y: %.2f  %@", x, y, dirStr];

    // 通过 UDP 发送摇杆数据
    NSString *udpData = [NSString stringWithFormat:@"JS:%.2f,%.2f", x, y];
    [self.udpSender send:udpData];
}

/// 摇杆归中
- (void)joystickDidReturnToCenter:(JoystickView *)joystick {
    self.dataLabel.text = @"x: 0.00  y: 0.00  归中";

    // 发送归中指令
    [self.udpSender send:@"JS:0.00,0.00"];
}

/// 方向枚举转中文
- (NSString *)stringFromDirection:(JoystickDirection)direction {
    switch (direction) {
        case JoystickDirectionCenter:     return @"● 归中";
        case JoystickDirectionUp:         return @"⬆️ 上";
        case JoystickDirectionDown:       return @"⬇️ 下";
        case JoystickDirectionLeft:       return @"⬅️ 左";
        case JoystickDirectionRight:      return @"➡️ 右";
        case JoystickDirectionUpLeft:     return @"↖️ 左上";
        case JoystickDirectionUpRight:    return @"↗️ 右上";
        case JoystickDirectionDownLeft:   return @"↙️ 左下";
        case JoystickDirectionDownRight:  return @"↘️ 右下";
    }
}

@end
