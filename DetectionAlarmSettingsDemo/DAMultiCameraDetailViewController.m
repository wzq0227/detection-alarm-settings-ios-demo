#import "DAMultiCameraDetailViewController.h"
#import "DAMultiCameraDiagramView.h"
#import "DASettingsTableViewCell.h"
#import "DASTokens.h"
#import <Masonry/Masonry.h>

typedef NS_ENUM(NSInteger, DAMultiCameraDetailSection) {
    DAMultiCameraDetailSectionDiagram,
    DAMultiCameraDetailSectionCameras,
    DAMultiCameraDetailSectionEnabledDetections,
    DAMultiCameraDetailSectionCount
};

@interface DAMultiCameraDetailViewController () <UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, strong) UIView *navigationBar;
@property (nonatomic, strong) UIButton *backButton;
@property (nonatomic, strong) UILabel *navigationTitleLabel;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray<NSMutableDictionary<NSString *, id> *> *cameraItems;
@property (nonatomic, copy) NSArray<NSString *> *enabledDetections;

@end

@implementation DAMultiCameraDetailViewController

- (instancetype)initWithCameraItems:(NSArray<NSDictionary<NSString *, id> *> *)cameraItems
                  enabledDetections:(NSArray<NSString *> *)enabledDetections {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _cameraItems = [NSMutableArray arrayWithCapacity:cameraItems.count];
        for (NSDictionary<NSString *, id> *item in cameraItems) {
            [_cameraItems addObject:[item mutableCopy]];
        }
        _enabledDetections = [enabledDetections copy];
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = DASTokens.backgroundColor;
    [self setupNavigationBar];
    [self setupTableView];
}

- (void)setupNavigationBar {
    self.navigationBar = [[UIView alloc] init];
    self.navigationBar.backgroundColor = DASTokens.cardColor;
    [self.view addSubview:self.navigationBar];

    self.backButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.backButton.tintColor = DASTokens.textPrimaryColor;
    self.backButton.accessibilityLabel = @"返回";
    [self.backButton setImage:[UIImage systemImageNamed:@"chevron.left"] forState:UIControlStateNormal];
    [self.backButton addTarget:self action:@selector(handleBackButtonTap) forControlEvents:UIControlEventTouchUpInside];
    [self.navigationBar addSubview:self.backButton];

    self.navigationTitleLabel = [[UILabel alloc] init];
    self.navigationTitleLabel.text = @"侦测报警设置";
    self.navigationTitleLabel.textColor = DASTokens.textPrimaryColor;
    self.navigationTitleLabel.font = DASTokens.navigationTitleFont;
    self.navigationTitleLabel.textAlignment = NSTextAlignmentCenter;
    [self.navigationBar addSubview:self.navigationTitleLabel];

    [self.navigationBar mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop);
        make.leading.trailing.equalTo(self.view);
        make.height.mas_equalTo(44.0);
    }];
    [self.backButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.leading.equalTo(self.navigationBar).offset(8.0);
        make.centerY.equalTo(self.navigationBar);
        make.width.mas_equalTo(40.0);
        make.height.mas_equalTo(44.0);
    }];
    [self.navigationTitleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self.navigationBar);
    }];
}

- (void)setupTableView {
    self.tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.tableView.backgroundColor = UIColor.clearColor;
    self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.tableView.showsVerticalScrollIndicator = NO;
    self.tableView.dataSource = self;
    self.tableView.delegate = self;
    self.tableView.contentInset = UIEdgeInsetsMake(15.0, 0.0, 24.0, 0.0);
    [self.view addSubview:self.tableView];

    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.navigationBar.mas_bottom);
        make.leading.trailing.equalTo(self.view);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
    }];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return DAMultiCameraDetailSectionCount;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == DAMultiCameraDetailSectionCameras) {
        return self.cameraItems.count;
    }
    return 1;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == DAMultiCameraDetailSectionDiagram) {
        return [self makeDiagramCell];
    }
    if (indexPath.section == DAMultiCameraDetailSectionEnabledDetections) {
        return [self makeEnabledDetectionsCell];
    }
    return [self makeCameraCellAtIndex:indexPath.row];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == DAMultiCameraDetailSectionDiagram) {
        return 212.0;
    }
    if (indexPath.section == DAMultiCameraDetailSectionEnabledDetections) {
        return 76.0;
    }
    return 64.0;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return 0.01;
}

- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section {
    return section == DAMultiCameraDetailSectionDiagram ? 10.0 : 0.01;
}

- (UITableViewCell *)makeDiagramCell {
    UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    cell.backgroundColor = UIColor.clearColor;
    cell.contentView.backgroundColor = UIColor.clearColor;

    UILabel *descriptionLabel = [[UILabel alloc] init];
    descriptionLabel.text = @"支持为不同镜头分别开启智能侦测";
    descriptionLabel.textColor = DASTokens.textSecondaryColor;
    descriptionLabel.font = DASTokens.descriptionFont;
    [cell.contentView addSubview:descriptionLabel];

    DAMultiCameraDiagramView *diagramView = [[DAMultiCameraDiagramView alloc] initWithCameraNames:[self cameraNames]];
    [cell.contentView addSubview:diagramView];

    [descriptionLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(cell.contentView);
        make.leading.equalTo(cell.contentView).offset(28.0);
    }];
    [diagramView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(descriptionLabel.mas_bottom).offset(10.0);
        make.leading.equalTo(cell.contentView).offset(12.0);
        make.trailing.equalTo(cell.contentView).offset(-12.0);
        make.height.mas_equalTo(180.0);
    }];

    return cell;
}

- (UITableViewCell *)makeCameraCellAtIndex:(NSUInteger)index {
    NSMutableDictionary<NSString *, id> *item = self.cameraItems[index];
    DASettingsTableViewCell *cell = [[DASettingsTableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    [cell configureWithTitle:item[@"title"]
                    subtitle:nil
               accessoryType:DASettingsTableViewCellAccessoryTypeSwitch
                  detailView:nil];
    [cell.switchView setOn:[item[@"selected"] boolValue] animated:NO];
    cell.switchView.tag = (NSInteger)index;
    cell.switchView.accessibilityIdentifier = [NSString stringWithFormat:@"camera-%@-switch", item[@"key"]];
    [cell.switchView addTarget:self action:@selector(handleCameraSwitchChanged:) forControlEvents:UIControlEventValueChanged];
    return cell;
}

- (UITableViewCell *)makeEnabledDetectionsCell {
    UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    cell.backgroundColor = UIColor.clearColor;
    cell.contentView.backgroundColor = UIColor.clearColor;

    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"已开启的智能侦测功能如下：";
    titleLabel.textColor = DASTokens.textSecondaryColor;
    titleLabel.font = DASTokens.descriptionFont;
    [cell.contentView addSubview:titleLabel];

    UIStackView *chipStackView = [[UIStackView alloc] init];
    chipStackView.axis = UILayoutConstraintAxisHorizontal;
    chipStackView.spacing = 8.0;
    chipStackView.alignment = UIStackViewAlignmentLeading;
    [cell.contentView addSubview:chipStackView];

    for (NSString *title in self.enabledDetections) {
        [chipStackView addArrangedSubview:[self makeChipLabelWithTitle:title]];
    }

    [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(cell.contentView);
        make.leading.equalTo(cell.contentView).offset(28.0);
    }];
    [chipStackView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(titleLabel.mas_bottom).offset(10.0);
        make.leading.equalTo(cell.contentView).offset(12.0);
        make.trailing.lessThanOrEqualTo(cell.contentView).offset(-12.0);
        make.height.mas_equalTo(29.0);
    }];

    return cell;
}

- (UILabel *)makeChipLabelWithTitle:(NSString *)title {
    UILabel *label = [[UILabel alloc] init];
    label.text = title;
    label.textColor = DASTokens.primaryColor;
    label.font = DASTokens.descriptionFont;
    label.textAlignment = NSTextAlignmentCenter;
    label.backgroundColor = [DASTokens.primaryColor colorWithAlphaComponent:0.08];
    label.layer.cornerRadius = 14.5;
    label.layer.masksToBounds = YES;
    [label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(72.0);
        make.height.mas_equalTo(29.0);
    }];
    return label;
}

- (NSArray<NSString *> *)cameraNames {
    NSMutableArray<NSString *> *names = [NSMutableArray arrayWithCapacity:self.cameraItems.count];
    for (NSDictionary<NSString *, id> *item in self.cameraItems) {
        [names addObject:item[@"title"]];
    }
    return names;
}

- (void)handleCameraSwitchChanged:(DASettingSwitchView *)sender {
    if (sender.tag < 0 || sender.tag >= (NSInteger)self.cameraItems.count) {
        return;
    }

    NSMutableDictionary<NSString *, id> *item = self.cameraItems[(NSUInteger)sender.tag];
    item[@"selected"] = @(sender.isOn);
    [self.delegate multiCameraDetailViewController:self didUpdateCameraSelections:[self immutableCameraItems]];
}

- (NSArray<NSDictionary<NSString *, id> *> *)immutableCameraItems {
    NSMutableArray<NSDictionary<NSString *, id> *> *items = [NSMutableArray arrayWithCapacity:self.cameraItems.count];
    for (NSDictionary<NSString *, id> *item in self.cameraItems) {
        [items addObject:[item copy]];
    }
    return items;
}

- (void)handleBackButtonTap {
    [self.delegate multiCameraDetailViewController:self didUpdateCameraSelections:[self immutableCameraItems]];
    [self.navigationController popViewControllerAnimated:YES];
}

@end
