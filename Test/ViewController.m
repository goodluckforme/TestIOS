//
//  ViewController.m
//  Test
//
//  Created by maqi on 2026/6/16.
//

#import "ViewController.h"
#import "DetailViewController.h"

@interface ViewController ()

@property (nonatomic, strong) UIButton *jumpButton;

@end

@implementation ViewController

- (void)viewDidLoad
{
    [super viewDidLoad];

    self.title = @"首页";
    self.view.backgroundColor = [UIColor whiteColor];

    [self setupButton];
}

- (void)setupButton
{
    self.jumpButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.jumpButton.translatesAutoresizingMaskIntoConstraints = NO;
    [self.jumpButton setTitle:@"跳转到详情页" forState:UIControlStateNormal];
    self.jumpButton.titleLabel.font = [UIFont systemFontOfSize:20 weight:UIFontWeightMedium];
    [self.jumpButton addTarget:self action:@selector(jumpTapped) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:self.jumpButton];
    [NSLayoutConstraint activateConstraints:@[
        [self.jumpButton.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.jumpButton.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
    ]];
}

- (void)jumpTapped
{
    DetailViewController *detailVC = [[DetailViewController alloc] init];
    [self.navigationController pushViewController:detailVC animated:YES];
}

@end
