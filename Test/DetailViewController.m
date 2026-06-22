//
//  DetailViewController.m
//  Test
//
//  Created by maqi on 2026/6/18.
//

#import "DetailViewController.h"

@interface DetailViewController ()

@property (nonatomic, strong) UIImageView *headerImageView;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSArray<NSString *> *items;

@end

@implementation DetailViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
    self.title = @"详情页";

    // 模拟数据
    self.items = @[
        @"第 1 行",  @"第 2 行",  @"第 3 行",  @"第 4 行",  @"第 5 行",  @"第 6 行",  @"第 7 行",
        @"第 8 行",  @"第 9 行",  @"第 10 行", @"第 11 行", @"第 12 行", @"第 13 行", @"第 14 行",
        @"第 15 行", @"第 16 行", @"第 17 行", @"第 18 行", @"第 19 行", @"第 20 行"
    ];

    [self setupImageView];
    [self setupTableView];
}

- (void)setupImageView
{
    self.headerImageView = [[UIImageView alloc] init];
    self.headerImageView.translatesAutoresizingMaskIntoConstraints = NO;
    self.headerImageView.contentMode = UIViewContentModeScaleAspectFill;
    self.headerImageView.clipsToBounds = YES;
    self.headerImageView.backgroundColor = [UIColor lightGrayColor];

    // 用 SF Symbols 作为示例图片（实际可换本地图片）
    UIImage *image = [UIImage systemImageNamed:@"photo.fill"];
    self.headerImageView.image = image;

    self.headerImageView.tintColor = [UIColor systemBlueColor];

    [self.view addSubview:self.headerImageView];
}

- (void)setupTableView
{
    self.tableView = [[UITableView alloc] init];
    self.tableView.translatesAutoresizingMaskIntoConstraints = NO;
    self.tableView.dataSource = self;
    [self.tableView registerClass:[UITableViewCell class] forCellReuseIdentifier:@"Cell"];

    [self.view addSubview:self.tableView];

    // 布局约束：图片在上方(固定高度 250)，表格在图片下方填满剩余空间
    [NSLayoutConstraint activateConstraints:@[
        // 图片
        [self.headerImageView.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor],
        [self.headerImageView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.headerImageView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.headerImageView.heightAnchor constraintEqualToConstant:250],

        // 表格
        [self.tableView.topAnchor constraintEqualToAnchor:self.headerImageView.bottomAnchor],
        [self.tableView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.tableView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.tableView.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
    ]];
}

#pragma mark - UITableViewDataSource

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return self.items.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"Cell" forIndexPath:indexPath];
    cell.textLabel.text = self.items[indexPath.row];
    return cell;
}

@end
