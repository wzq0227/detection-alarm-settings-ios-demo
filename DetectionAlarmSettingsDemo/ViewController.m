#import "ViewController.h"
#import "DAAIHeroCardView.h"
#import "DAMockDataProvider.h"
#import "DASettingCardView.h"
#import "DASettingListItemView.h"
#import "DASTokens.h"

@interface ViewController ()

@property (nonatomic, strong) UIView *navigationBar;
@property (nonatomic, strong) UIButton *backButton;
@property (nonatomic, strong) UILabel *navigationTitleLabel;
@property (nonatomic, strong) UIScrollView *contentScrollView;
@property (nonatomic, strong) UIStackView *contentStackView;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor = DASTokens.backgroundColor;

    [self setupNavigationBar];
    [self setupContentContainer];
}

- (void)setupNavigationBar {
    NSDictionary<NSString *, id> *pageData = [DAMockDataProvider alarmSettingData];

    self.navigationBar = [[UIView alloc] init];
    self.navigationBar.translatesAutoresizingMaskIntoConstraints = NO;
    self.navigationBar.backgroundColor = DASTokens.cardColor;
    [self.view addSubview:self.navigationBar];

    self.backButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.backButton.translatesAutoresizingMaskIntoConstraints = NO;
    self.backButton.tintColor = DASTokens.textPrimaryColor;
    self.backButton.accessibilityLabel = @"返回";
    UIImage *backImage = [UIImage systemImageNamed:@"chevron.left"];
    [self.backButton setImage:backImage forState:UIControlStateNormal];
    [self.backButton addTarget:self action:@selector(handleBackButtonTap) forControlEvents:UIControlEventTouchUpInside];
    [self.navigationBar addSubview:self.backButton];

    self.navigationTitleLabel = [[UILabel alloc] init];
    self.navigationTitleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.navigationTitleLabel.text = pageData[@"pageTitle"];
    self.navigationTitleLabel.textColor = DASTokens.textPrimaryColor;
    self.navigationTitleLabel.font = DASTokens.navigationTitleFont;
    self.navigationTitleLabel.textAlignment = NSTextAlignmentCenter;
    [self.navigationBar addSubview:self.navigationTitleLabel];

    [NSLayoutConstraint activateConstraints:@[
        [self.navigationBar.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor],
        [self.navigationBar.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.navigationBar.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.navigationBar.heightAnchor constraintEqualToConstant:44.0],

        [self.backButton.leadingAnchor constraintEqualToAnchor:self.navigationBar.leadingAnchor constant:8.0],
        [self.backButton.centerYAnchor constraintEqualToAnchor:self.navigationBar.centerYAnchor],
        [self.backButton.widthAnchor constraintEqualToConstant:40.0],
        [self.backButton.heightAnchor constraintEqualToConstant:44.0],

        [self.navigationTitleLabel.centerXAnchor constraintEqualToAnchor:self.navigationBar.centerXAnchor],
        [self.navigationTitleLabel.centerYAnchor constraintEqualToAnchor:self.navigationBar.centerYAnchor]
    ]];
}

- (void)setupContentContainer {
    NSDictionary<NSString *, id> *pageData = [DAMockDataProvider alarmSettingData];
    NSArray<NSDictionary<NSString *, id> *> *detections = pageData[@"detections"];
    NSDictionary<NSString *, id> *aiAnalysis = pageData[@"aiAnalysis"];
    NSDictionary<NSString *, id> *multiCamera = pageData[@"multiCamera"];

    self.contentScrollView = [[UIScrollView alloc] init];
    self.contentScrollView.translatesAutoresizingMaskIntoConstraints = NO;
    self.contentScrollView.alwaysBounceVertical = YES;
    self.contentScrollView.showsVerticalScrollIndicator = NO;
    self.contentScrollView.backgroundColor = UIColor.clearColor;
    [self.view addSubview:self.contentScrollView];

    self.contentStackView = [[UIStackView alloc] init];
    self.contentStackView.translatesAutoresizingMaskIntoConstraints = NO;
    self.contentStackView.axis = UILayoutConstraintAxisVertical;
    self.contentStackView.spacing = 10.0;
    [self.contentScrollView addSubview:self.contentStackView];

    DAAIHeroCardView *heroCardView = [[DAAIHeroCardView alloc] initWithData:pageData[@"aiCard"]];
    DASettingCardView *aiAnalysisCard = [self makeAIAnalysisCardWithData:aiAnalysis];
    UILabel *detectionSectionLabel = [self makeSectionTitleLabelWithText:@"智能侦测设置"];
    DASettingCardView *detectionSettingsCard = [self makeDetectionSettingsCardWithDetections:detections];
    DASettingCardView *multiCameraCard = [self makeMultiCameraCardWithData:multiCamera];

    [self.contentStackView addArrangedSubview:heroCardView];
    [self.contentStackView addArrangedSubview:aiAnalysisCard];
    [self.contentStackView setCustomSpacing:18.0 afterView:aiAnalysisCard];
    [self.contentStackView addArrangedSubview:detectionSectionLabel];
    [self.contentStackView setCustomSpacing:8.0 afterView:detectionSectionLabel];
    [self.contentStackView addArrangedSubview:detectionSettingsCard];
    [self.contentStackView addArrangedSubview:multiCameraCard];

    [NSLayoutConstraint activateConstraints:@[
        [self.contentScrollView.topAnchor constraintEqualToAnchor:self.navigationBar.bottomAnchor constant:25.0],
        [self.contentScrollView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.contentScrollView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.contentScrollView.bottomAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.bottomAnchor],

        [self.contentStackView.topAnchor constraintEqualToAnchor:self.contentScrollView.contentLayoutGuide.topAnchor],
        [self.contentStackView.leadingAnchor constraintEqualToAnchor:self.contentScrollView.frameLayoutGuide.leadingAnchor constant:12.0],
        [self.contentStackView.trailingAnchor constraintEqualToAnchor:self.contentScrollView.frameLayoutGuide.trailingAnchor constant:-12.0],
        [self.contentStackView.bottomAnchor constraintEqualToAnchor:self.contentScrollView.contentLayoutGuide.bottomAnchor],

        [heroCardView.heightAnchor constraintEqualToConstant:142.0],
        [multiCameraCard.heightAnchor constraintEqualToConstant:154.0]
    ]];
}

- (DASettingCardView *)makeAIAnalysisCardWithData:(NSDictionary<NSString *, id> *)data {
    DASettingCardView *cardView = [[DASettingCardView alloc] initWithContentInsets:UIEdgeInsetsMake(16.0, 16.0, 16.0, 16.0) spacing:0.0];
    DASettingListItemView *itemView = [[DASettingListItemView alloc] initWithTitle:data[@"title"]
                                                                       description:data[@"description"]
                                                                     accessoryType:DASettingListItemAccessoryTypeSwitch];
    [itemView.switchView setOn:[data[@"enabled"] boolValue] animated:NO];
    itemView.switchView.accessibilityIdentifier = @"ai-analysis-switch";
    [itemView.switchView addTarget:self action:@selector(handleSettingSwitchValueChanged:) forControlEvents:UIControlEventValueChanged];
    [cardView addContentView:itemView];
    return cardView;
}

- (DASettingCardView *)makeDetectionSettingsCardWithDetections:(NSArray<NSDictionary<NSString *, id> *> *)detections {
    DASettingCardView *cardView = [[DASettingCardView alloc] initWithContentInsets:UIEdgeInsetsMake(0.0, 16.0, 0.0, 16.0) spacing:0.0];

    [detections enumerateObjectsUsingBlock:^(NSDictionary<NSString *, id> *itemData, NSUInteger index, BOOL *stop) {
        DASettingListItemView *itemView = [[DASettingListItemView alloc] initWithTitle:itemData[@"title"]
                                                                           description:nil
                                                                         accessoryType:DASettingListItemAccessoryTypeSwitch];
        [itemView.switchView setOn:[itemData[@"enabled"] boolValue] animated:NO];
        itemView.switchView.accessibilityIdentifier = [NSString stringWithFormat:@"detection-%@-switch", itemData[@"key"]];
        [itemView.switchView addTarget:self action:@selector(handleSettingSwitchValueChanged:) forControlEvents:UIControlEventValueChanged];
        [cardView addContentView:itemView];
        [itemView.heightAnchor constraintEqualToConstant:54.0].active = YES;

        if (index < detections.count - 1) {
            [cardView addContentView:[self makeSeparatorView]];
        }
    }];

    return cardView;
}

- (DASettingCardView *)makeMultiCameraCardWithData:(NSDictionary<NSString *, id> *)data {
    DASettingCardView *cardView = [[DASettingCardView alloc] initWithContentInsets:UIEdgeInsetsMake(16.0, 16.0, 16.0, 16.0) spacing:0.0];
    DASettingListItemView *itemView = [[DASettingListItemView alloc] initWithTitle:data[@"title"]
                                                                       description:data[@"description"]
                                                                     accessoryType:DASettingListItemAccessoryTypeArrow];
    [itemView setDetailContentView:[self makeMultiCameraActiveViewWithData:data]];
    [cardView addContentView:itemView];

    UITapGestureRecognizer *tapRecognizer = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleMultiCameraCardTap)];
    [cardView addGestureRecognizer:tapRecognizer];
    cardView.accessibilityIdentifier = @"multi-camera-card";
    return cardView;
}

- (UIView *)makeMultiCameraActiveViewWithData:(NSDictionary<NSString *, id> *)data {
    UIView *containerView = [[UIView alloc] init];
    containerView.translatesAutoresizingMaskIntoConstraints = NO;
    containerView.backgroundColor = DASTokens.backgroundColor;
    containerView.layer.cornerRadius = 10.0;
    containerView.layer.masksToBounds = YES;

    UIStackView *textStackView = [[UIStackView alloc] init];
    textStackView.translatesAutoresizingMaskIntoConstraints = NO;
    textStackView.axis = UILayoutConstraintAxisVertical;
    textStackView.spacing = 5.0;
    [containerView addSubview:textStackView];

    UILabel *activeLabel = [[UILabel alloc] init];
    activeLabel.text = data[@"activeLabel"];
    activeLabel.textColor = DASTokens.textPrimaryColor;
    activeLabel.font = DASTokens.bodyFont;
    [textStackView addArrangedSubview:activeLabel];

    UILabel *cameraLabel = [[UILabel alloc] init];
    cameraLabel.text = [self cameraListTextFromData:data];
    cameraLabel.textColor = DASTokens.textSecondaryColor;
    cameraLabel.font = DASTokens.descriptionFont;
    cameraLabel.numberOfLines = 1;
    [textStackView addArrangedSubview:cameraLabel];

    [NSLayoutConstraint activateConstraints:@[
        [containerView.heightAnchor constraintEqualToConstant:58.0],
        [textStackView.leadingAnchor constraintEqualToAnchor:containerView.leadingAnchor constant:12.0],
        [textStackView.trailingAnchor constraintEqualToAnchor:containerView.trailingAnchor constant:-12.0],
        [textStackView.centerYAnchor constraintEqualToAnchor:containerView.centerYAnchor]
    ]];

    return containerView;
}

- (NSString *)cameraListTextFromData:(NSDictionary<NSString *, id> *)data {
    NSArray<NSString *> *cameras = data[@"cameras"];
    return [cameras componentsJoinedByString:@"、"];
}

- (UILabel *)makeSectionTitleLabelWithText:(NSString *)text {
    UILabel *label = [[UILabel alloc] init];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    label.text = text;
    label.textColor = DASTokens.textSecondaryColor;
    label.font = DASTokens.descriptionFont;
    return label;
}

- (UIView *)makeSeparatorView {
    UIView *separatorView = [[UIView alloc] init];
    separatorView.translatesAutoresizingMaskIntoConstraints = NO;
    separatorView.backgroundColor = [DASTokens.backgroundColor colorWithAlphaComponent:1.0];
    [separatorView.heightAnchor constraintEqualToConstant:0.5].active = YES;
    return separatorView;
}

- (void)handleBackButtonTap {
    NSLog(@"Detection alarm settings back tapped");
}

- (void)handleSettingSwitchValueChanged:(DASettingSwitchView *)sender {
    NSLog(@"Detection alarm setting switched: %@ = %@", sender.accessibilityIdentifier, sender.isOn ? @"on" : @"off");
}

- (void)handleMultiCameraCardTap {
    NSLog(@"Multi-camera detection card tapped");
}

@end
