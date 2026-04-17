#import "ViewController.h"
#import "DAMockDataProvider.h"
#import "DASTokens.h"

@interface ViewController ()

@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *subtitleLabel;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor = DASTokens.backgroundColor;

    [self setupPlaceholderContent];
}

- (void)setupPlaceholderContent {
    NSDictionary<NSString *, id> *pageData = [DAMockDataProvider alarmSettingData];
    NSArray<NSDictionary<NSString *, id> *> *detections = pageData[@"detections"];

    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.titleLabel.text = pageData[@"pageTitle"];
    self.titleLabel.textColor = DASTokens.textPrimaryColor;
    self.titleLabel.font = DASTokens.navigationTitleFont;
    self.titleLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:self.titleLabel];

    self.subtitleLabel = [[UILabel alloc] init];
    self.subtitleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.subtitleLabel.text = [NSString stringWithFormat:@"Mock 数据已接入 · %lu 项侦测", (unsigned long)detections.count];
    self.subtitleLabel.textColor = DASTokens.textSecondaryColor;
    self.subtitleLabel.font = DASTokens.bodyFont;
    self.subtitleLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:self.subtitleLabel];

    [NSLayoutConstraint activateConstraints:@[
        [self.titleLabel.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor constant:18.0],
        [self.titleLabel.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],

        [self.subtitleLabel.topAnchor constraintEqualToAnchor:self.titleLabel.bottomAnchor constant:16.0],
        [self.subtitleLabel.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor]
    ]];
}

@end
