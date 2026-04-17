#import "ViewController.h"
#import "DAAIHeroCardView.h"
#import "DAMockDataProvider.h"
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

    UILabel *placeholderLabel = [[UILabel alloc] init];
    placeholderLabel.translatesAutoresizingMaskIntoConstraints = NO;
    placeholderLabel.text = [NSString stringWithFormat:@"页面容器已就绪 · %lu 项 mock 侦测", (unsigned long)detections.count];
    placeholderLabel.textColor = DASTokens.textSecondaryColor;
    placeholderLabel.font = DASTokens.descriptionFont;
    placeholderLabel.textAlignment = NSTextAlignmentCenter;

    UIView *placeholderCard = [[UIView alloc] init];
    placeholderCard.translatesAutoresizingMaskIntoConstraints = NO;
    placeholderCard.backgroundColor = DASTokens.cardColor;
    placeholderCard.layer.cornerRadius = 12.0;
    placeholderCard.layer.masksToBounds = YES;
    [placeholderCard addSubview:placeholderLabel];

    DAAIHeroCardView *heroCardView = [[DAAIHeroCardView alloc] initWithData:pageData[@"aiCard"]];
    [self.contentStackView addArrangedSubview:heroCardView];
    [self.contentStackView addArrangedSubview:placeholderCard];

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
        [placeholderCard.heightAnchor constraintEqualToConstant:54.0],
        [placeholderLabel.centerXAnchor constraintEqualToAnchor:placeholderCard.centerXAnchor],
        [placeholderLabel.centerYAnchor constraintEqualToAnchor:placeholderCard.centerYAnchor]
    ]];
}

- (void)handleBackButtonTap {
    NSLog(@"Detection alarm settings back tapped");
}

@end
