#import "ViewController.h"
#import "DAAccessoryArrowView.h"
#import "DAHeroTableViewCell.h"
#import "DAMockDataProvider.h"
#import "DAMultiCameraDetailViewController.h"
#import "DASettingsTableViewCell.h"
#import "DASTokens.h"
#import <Masonry/Masonry.h>

typedef NS_ENUM(NSInteger, DAAlarmSettingsSection) {
    DAAlarmSettingsSectionHero,
    DAAlarmSettingsSectionMultiCamera,
    DAAlarmSettingsSectionAIAnalysis,
    DAAlarmSettingsSectionDetections,
    DAAlarmSettingsSectionCount
};

@interface ViewController () <UITableViewDataSource, UITableViewDelegate, DAMultiCameraDetailViewControllerDelegate>

@property (nonatomic, strong) UIView *navigationBar;
@property (nonatomic, strong) UIButton *backButton;
@property (nonatomic, strong) UILabel *navigationTitleLabel;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, copy) NSDictionary<NSString *, id> *pageData;
@property (nonatomic, strong) NSMutableArray<NSMutableDictionary<NSString *, id> *> *cameraItems;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];

    self.pageData = [DAMockDataProvider alarmSettingData];
    self.cameraItems = [self mutableCameraItemsFromData:self.pageData[@"multiCamera"][@"cameras"]];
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
    self.navigationTitleLabel.text = self.pageData[@"pageTitle"];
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
    self.tableView.contentInset = UIEdgeInsetsMake(25.0, 0.0, 24.0, 0.0);
    [self.view addSubview:self.tableView];

    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.navigationBar.mas_bottom);
        make.leading.trailing.equalTo(self.view);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
    }];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return DAAlarmSettingsSectionCount;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == DAAlarmSettingsSectionDetections) {
        return [self.pageData[@"detections"] count];
    }
    return 1;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    switch (indexPath.section) {
        case DAAlarmSettingsSectionHero:
            return [self makeHeroCell];
        case DAAlarmSettingsSectionMultiCamera:
            return [self makeMultiCameraCell];
        case DAAlarmSettingsSectionAIAnalysis:
            return [self makeAIAnalysisCell];
        case DAAlarmSettingsSectionDetections:
            return [self makeDetectionCellAtIndex:indexPath.row];
        case DAAlarmSettingsSectionCount:
            return [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    }
    return [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    switch (indexPath.section) {
        case DAAlarmSettingsSectionHero:
            return 152.0;
        case DAAlarmSettingsSectionMultiCamera:
            return [self selectedCameraNames].count > 0 ? 164.0 : 141.0;
        case DAAlarmSettingsSectionAIAnalysis:
            return 85.0;
        case DAAlarmSettingsSectionDetections:
            return 64.0;
        case DAAlarmSettingsSectionCount:
            return 0.0;
    }
    return 0.0;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return section == DAAlarmSettingsSectionDetections ? 27.0 : 0.01;
}

- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section {
    return 0.01;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    if (section != DAAlarmSettingsSectionDetections) {
        return nil;
    }

    UIView *headerView = [[UIView alloc] init];
    headerView.backgroundColor = UIColor.clearColor;
    UILabel *label = [[UILabel alloc] init];
    label.text = @"智能侦测设置";
    label.textColor = DASTokens.textSecondaryColor;
    label.font = DASTokens.descriptionFont;
    [headerView addSubview:label];

    [label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.leading.equalTo(headerView).offset(25.5);
        make.top.equalTo(headerView);
    }];

    return headerView;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == DAAlarmSettingsSectionMultiCamera) {
        [self pushMultiCameraDetailPage];
    }
}

- (UITableViewCell *)makeHeroCell {
    DAHeroTableViewCell *cell = [[DAHeroTableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    [cell configureWithData:self.pageData[@"aiCard"]];
    return cell;
}

- (UITableViewCell *)makeMultiCameraCell {
    NSDictionary<NSString *, id> *data = self.pageData[@"multiCamera"];
    DASettingsTableViewCell *cell = [[DASettingsTableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    [cell configureWithTitle:data[@"title"]
                    subtitle:data[@"description"]
               accessoryType:DASettingsTableViewCellAccessoryTypeNone
                  detailView:[self makeMultiCameraDetailViewWithData:data]];
    cell.accessibilityIdentifier = @"multi-camera-card";
    return cell;
}

- (UITableViewCell *)makeAIAnalysisCell {
    NSDictionary<NSString *, id> *data = self.pageData[@"aiAnalysis"];
    DASettingsTableViewCell *cell = [[DASettingsTableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    [cell configureWithTitle:data[@"title"]
                    subtitle:data[@"description"]
               accessoryType:DASettingsTableViewCellAccessoryTypeSwitch
                  detailView:nil];
    [cell.switchView setOn:[data[@"enabled"] boolValue] animated:NO];
    cell.switchView.accessibilityIdentifier = @"ai-analysis-switch";
    [cell.switchView addTarget:self action:@selector(handleSettingSwitchValueChanged:) forControlEvents:UIControlEventValueChanged];
    return cell;
}

- (UITableViewCell *)makeDetectionCellAtIndex:(NSUInteger)index {
    NSArray<NSDictionary<NSString *, id> *> *detections = self.pageData[@"detections"];
    NSDictionary<NSString *, id> *itemData = detections[index];
    DASettingsTableViewCell *cell = [[DASettingsTableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    [cell configureWithTitle:itemData[@"title"]
                    subtitle:nil
               accessoryType:DASettingsTableViewCellAccessoryTypeSwitch
                  detailView:nil];
    [cell.switchView setOn:[itemData[@"enabled"] boolValue] animated:NO];
    cell.switchView.accessibilityIdentifier = [NSString stringWithFormat:@"detection-%@-switch", itemData[@"key"]];
    [cell.switchView addTarget:self action:@selector(handleSettingSwitchValueChanged:) forControlEvents:UIControlEventValueChanged];
    return cell;
}

- (UIView *)makeMultiCameraDetailViewWithData:(NSDictionary<NSString *, id> *)data {
    NSArray<NSString *> *selectedNames = [self selectedCameraNames];
    BOOL hasSelection = selectedNames.count > 0;

    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = DASTokens.backgroundColor;
    containerView.layer.cornerRadius = 10.0;
    containerView.layer.masksToBounds = YES;

    DAAccessoryArrowView *arrowView = [[DAAccessoryArrowView alloc] init];
    [containerView addSubview:arrowView];

    if (hasSelection) {
        UIStackView *textStackView = [[UIStackView alloc] init];
        textStackView.axis = UILayoutConstraintAxisVertical;
        textStackView.spacing = 5.0;
        [containerView addSubview:textStackView];

        UILabel *activeLabel = [[UILabel alloc] init];
        activeLabel.text = data[@"activeLabel"];
        activeLabel.textColor = DASTokens.textPrimaryColor;
        activeLabel.font = DASTokens.bodyFont;
        [textStackView addArrangedSubview:activeLabel];

        UILabel *cameraLabel = [[UILabel alloc] init];
        cameraLabel.text = [selectedNames componentsJoinedByString:@"、"];
        cameraLabel.textColor = DASTokens.textSecondaryColor;
        cameraLabel.font = DASTokens.descriptionFont;
        cameraLabel.numberOfLines = 1;
        [textStackView addArrangedSubview:cameraLabel];

        [textStackView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.leading.equalTo(containerView).offset(12.0);
            make.trailing.lessThanOrEqualTo(arrowView.mas_leading).offset(-12.0);
            make.centerY.equalTo(containerView);
        }];
    } else {
        UILabel *emptyLabel = [[UILabel alloc] init];
        emptyLabel.text = data[@"emptyTitle"];
        emptyLabel.textColor = DASTokens.textSecondaryColor;
        emptyLabel.font = DASTokens.descriptionFont;
        [containerView addSubview:emptyLabel];

        [emptyLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.leading.equalTo(containerView).offset(12.0);
            make.centerY.equalTo(containerView);
            make.trailing.lessThanOrEqualTo(arrowView.mas_leading).offset(-12.0);
        }];
    }

    [containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(hasSelection ? 67.0 : 44.0);
    }];
    [arrowView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.trailing.equalTo(containerView).offset(-12.0);
        make.centerY.equalTo(containerView);
    }];

    return containerView;
}

- (void)pushMultiCameraDetailPage {
    NSDictionary<NSString *, id> *multiCamera = self.pageData[@"multiCamera"];
    DAMultiCameraDetailViewController *detailViewController = [[DAMultiCameraDetailViewController alloc] initWithCameraItems:[self immutableCameraItems]
                                                                                                          enabledDetections:multiCamera[@"enabledDetections"]];
    detailViewController.delegate = self;
    [self.navigationController pushViewController:detailViewController animated:YES];
}

- (NSMutableArray<NSMutableDictionary<NSString *, id> *> *)mutableCameraItemsFromData:(NSArray<NSDictionary<NSString *, id> *> *)items {
    NSMutableArray<NSMutableDictionary<NSString *, id> *> *mutableItems = [NSMutableArray arrayWithCapacity:items.count];
    for (NSDictionary<NSString *, id> *item in items) {
        [mutableItems addObject:[item mutableCopy]];
    }
    return mutableItems;
}

- (NSArray<NSDictionary<NSString *, id> *> *)immutableCameraItems {
    NSMutableArray<NSDictionary<NSString *, id> *> *items = [NSMutableArray arrayWithCapacity:self.cameraItems.count];
    for (NSDictionary<NSString *, id> *item in self.cameraItems) {
        [items addObject:[item copy]];
    }
    return items;
}

- (NSArray<NSString *> *)selectedCameraNames {
    NSMutableArray<NSString *> *names = [NSMutableArray array];
    for (NSDictionary<NSString *, id> *item in self.cameraItems) {
        if ([item[@"selected"] boolValue]) {
            [names addObject:item[@"title"]];
        }
    }
    return names;
}

- (void)multiCameraDetailViewController:(DAMultiCameraDetailViewController *)viewController
              didUpdateCameraSelections:(NSArray<NSDictionary<NSString *,id> *> *)cameraItems {
    self.cameraItems = [self mutableCameraItemsFromData:cameraItems];
    NSIndexPath *indexPath = [NSIndexPath indexPathForRow:0 inSection:DAAlarmSettingsSectionMultiCamera];
    [self.tableView reloadRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationAutomatic];
}

- (void)handleBackButtonTap {
    if (self.navigationController.viewControllers.count > 1) {
        [self.navigationController popViewControllerAnimated:YES];
        return;
    }
    NSLog(@"Detection alarm settings back tapped");
}

- (void)handleSettingSwitchValueChanged:(DASettingSwitchView *)sender {
    NSLog(@"Detection alarm setting switched: %@ = %@", sender.accessibilityIdentifier, sender.isOn ? @"on" : @"off");
}

@end
