//
//  DetailViewController.m
//  Test
//
//  Created by maqi on 2026/6/18.
//

#import "DetailViewController.h"

@interface DetailViewController ()

/// 页面顶部的示例图片
@property (nonatomic, strong) UIImageView *headerImageView;

/// 列表数据展示表格
@property (nonatomic, strong) UITableView *tableView;

/// 模拟列表数据源（20 条字符串）
@property (nonatomic, strong) NSArray<NSString *> *items;

@end

@implementation DetailViewController

#pragma mark - Lifecycle

/// 视图加载完成后的初始化
///
/// 设置页面标题、背景色、模拟数据，并构建图片区域和表格视图。
- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
    self.title = @"详情页";

    // 初始化 20 行模拟数据
    self.items = @[
        @"第 1 行",  @"第 2 行",  @"第 3 行",  @"第 4 行",  @"第 5 行",
        @"第 6 行",  @"第 7 行",  @"第 8 行",  @"第 9 行",  @"第 10 行",
        @"第 11 行", @"第 12 行", @"第 13 行", @"第 14 行", @"第 15 行",
        @"第 16 行", @"第 17 行", @"第 18 行", @"第 19 行", @"第 20 行"
    ];

    [self setupImageView];
    [self setupTableView];
}

#pragma mark - UI Setup

/// 配置页面头部的图片区域
///
/// 使用 SF Symbols 的 `photo.fill` 图标作为示例图片，
/// 实际项目可替换为本地资源或网络图片。
/// 图片区域高度固定为 250pt，宽度撑满屏幕。
- (void)setupImageView {
    self.headerImageView = [[UIImageView alloc] init];
    self.headerImageView.translatesAutoresizingMaskIntoConstraints = NO;
    self.headerImageView.contentMode = UIViewContentModeScaleAspectFill;
    self.headerImageView.clipsToBounds = YES;
    self.headerImageView.backgroundColor = [UIColor lightGrayColor];

    // 使用 SF Symbols 作为示例图片（正式可换本地图片或网络图）
    UIImage *image = [UIImage systemImageNamed:@"photo.fill"];
    self.headerImageView.image = image;
    self.headerImageView.tintColor = [UIColor systemBlueColor];

    [self.view addSubview:self.headerImageView];
}

/// 配置列表表格视图
///
/// 置于图片区域下方，填满剩余空间。
/// 注册默认 UITableViewCell 复用标识符 @"Cell"。
- (void)setupTableView {
    self.tableView = [[UITableView alloc] init];
    self.tableView.translatesAutoresizingMaskIntoConstraints = NO;
    self.tableView.dataSource = self;
    [self.tableView registerClass:[UITableViewCell class]
           forCellReuseIdentifier:@"Cell"];

    [self.view addSubview:self.tableView];

    // Auto Layout：图片在上方（固定高 250），表格在下方填满剩余空间
    [NSLayoutConstraint activateConstraints:@[
        // 图片约束 — 顶部、左右撑满，高度固定
        [self.headerImageView.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor],
        [self.headerImageView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.headerImageView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.headerImageView.heightAnchor constraintEqualToConstant:250],

        // 表格约束 — 紧贴图片底部，向下撑满
        [self.tableView.topAnchor constraintEqualToAnchor:self.headerImageView.bottomAnchor],
        [self.tableView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.tableView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.tableView.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
    ]];
}

#pragma mark - UITableViewDataSource

/// 返回列表行数
- (NSInteger)tableView:(UITableView *)tableView
 numberOfRowsInSection:(NSInteger)section {
    return self.items.count;
}

/// 配置并返回指定行的单元格
///
/// 从复用池取出单元格，设置其文字为对应的模拟数据项。
- (UITableViewCell *)tableView:(UITableView *)tableView
         cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"Cell"
                                                            forIndexPath:indexPath];
    cell.textLabel.text = self.items[indexPath.row];
    return cell;
}

@end
