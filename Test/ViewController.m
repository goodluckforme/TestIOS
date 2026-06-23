//
//  ViewController.m
//  Test
//
//  Created by maqi on 2026/6/16.
//

#import "ViewController.h"
#import "ControlViewController.h"

@interface ViewController ()

/// 全屏启动图片
@property (nonatomic, strong) UIImageView *splashImageView;

/// 倒计时标签
@property (nonatomic, strong) UILabel *countdownLabel;

/// 倒计时剩余秒数
@property (nonatomic, assign) NSInteger countdown;

@end

@implementation ViewController

#pragma mark - Lifecycle

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor = [UIColor whiteColor];
    self.countdown = 3;

    [self setupSplashImage];
    [self setupCountdownLabel];
    [self startCountdown];
}

#pragma mark - UI Setup

/// 配置全屏启动图片
- (void)setupSplashImage {
    self.splashImageView = [[UIImageView alloc] init];
    self.splashImageView.translatesAutoresizingMaskIntoConstraints = NO;
    self.splashImageView.contentMode = UIViewContentModeScaleAspectFit;
    self.splashImageView.clipsToBounds = YES;

    UIImage *image = [UIImage imageNamed:@"splash_logo"];
    self.splashImageView.image = image;

    [self.view addSubview:self.splashImageView];

    [NSLayoutConstraint activateConstraints:@[
        [self.splashImageView.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.splashImageView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.splashImageView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.splashImageView.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
    ]];
}

/// 配置倒计时标签
- (void)setupCountdownLabel {
    self.countdownLabel = [[UILabel alloc] init];
    self.countdownLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.countdownLabel.text = @"3";
    self.countdownLabel.font = [UIFont systemFontOfSize:64 weight:UIFontWeightBold];
    self.countdownLabel.textColor = [UIColor whiteColor];
    self.countdownLabel.textAlignment = NSTextAlignmentCenter;
    self.countdownLabel.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.4];
    self.countdownLabel.layer.cornerRadius = 40;
    self.countdownLabel.clipsToBounds = YES;

    [self.view addSubview:self.countdownLabel];

    // 倒计时放在屏幕右上角
    [NSLayoutConstraint activateConstraints:@[
        [self.countdownLabel.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.countdownLabel.bottomAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.bottomAnchor
                                                       constant:-60],
        [self.countdownLabel.widthAnchor constraintEqualToConstant:80],
        [self.countdownLabel.heightAnchor constraintEqualToConstant:80],
    ]];
}

#pragma mark - Countdown

/// 启动 3 秒倒计时
- (void)startCountdown {
    [NSTimer scheduledTimerWithTimeInterval:1.0
                                     target:self
                                   selector:@selector(countdownTick:)
                                   userInfo:nil
                                    repeats:YES];
}

/// 每秒触发一次，更新倒计时数字，归零后跳转
- (void)countdownTick:(NSTimer *)timer {
    self.countdown--;

    if (self.countdown > 0) {
        // 更新数字 + 弹跳动画
        self.countdownLabel.text = [NSString stringWithFormat:@"%ld", (long)self.countdown];
        self.countdownLabel.transform = CGAffineTransformMakeScale(1.3, 1.3);
        [UIView animateWithDuration:0.3 animations:^{
            self.countdownLabel.transform = CGAffineTransformIdentity;
        }];
    } else {
        // 倒计时结束，停止定时器，跳转到控制页面
        [timer invalidate];
        [self jumpToControl];
    }
}

/// 跳转到遥控赛车控制页面
- (void)jumpToControl {
    ControlViewController *controlVC = [[ControlViewController alloc] init];
    // 隐藏导航栏回退按钮，让控制页面全屏展示
    self.navigationItem.backBarButtonItem = [[UIBarButtonItem alloc]
                                              initWithTitle:@""
                                                      style:UIBarButtonItemStylePlain
                                                     target:nil
                                                     action:nil];
    [self.navigationController pushViewController:controlVC animated:YES];
}

@end
