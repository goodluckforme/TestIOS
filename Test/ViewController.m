//
//  ViewController.m
//  Test
//
//  Created by maqi on 2026/6/16.
//

#import "ViewController.h"
#import "DetailViewController.h"

@interface ViewController ()

/// 跳转到详情页的按钮
@property (nonatomic, strong) UIButton *jumpButton;

@end

@implementation ViewController

/// 视图加载完成后的初始化
///
/// 设置页面标题、背景色，并初始化按钮控件。
- (void)viewDidLoad {
    [super viewDidLoad];

    self.title = @"首页";
    self.view.backgroundColor = [UIColor whiteColor];

    [self setupButton];
}

/// 配置跳转按钮
///
/// 创建一个居中显示的"跳转到详情页"按钮。
/// 点击触发 `jumpTapped` 方法，push 到 DetailViewController。
- (void)setupButton {
    self.jumpButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.jumpButton.translatesAutoresizingMaskIntoConstraints = NO;
    [self.jumpButton setTitle:@"跳转到详情页" forState:UIControlStateNormal];
    self.jumpButton.titleLabel.font = [UIFont systemFontOfSize:20
                                          weight:UIFontWeightMedium];
    [self.jumpButton addTarget:self
                        action:@selector(jumpTapped)
              forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:self.jumpButton];

    // Auto Layout — 按钮水平垂直居中
    [NSLayoutConstraint activateConstraints:@[
        [self.jumpButton.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.jumpButton.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
    ]];
}

/// 点击"跳转到详情页"按钮的响应方法
///
/// 创建 DetailViewController 实例并推入导航栈。
- (void)jumpTapped {
    DetailViewController *detailVC = [[DetailViewController alloc] init];
    [self.navigationController pushViewController:detailVC animated:YES];
}

@end
