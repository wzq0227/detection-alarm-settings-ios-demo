#import "ViewController.h"

@interface ViewController ()

@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *subtitleLabel;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor = [UIColor colorWithRed:245.0 / 255.0
                                                green:247.0 / 255.0
                                                 blue:250.0 / 255.0
                                                alpha:1.0];

    [self setupPlaceholderContent];
}

- (void)setupPlaceholderContent {
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.titleLabel.text = @"侦测报警设置";
    self.titleLabel.textColor = [UIColor colorWithRed:16.0 / 255.0
                                                green:16.0 / 255.0
                                                 blue:16.0 / 255.0
                                                alpha:1.0];
    self.titleLabel.font = [UIFont systemFontOfSize:16.0 weight:UIFontWeightSemibold];
    self.titleLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:self.titleLabel];

    self.subtitleLabel = [[UILabel alloc] init];
    self.subtitleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.subtitleLabel.text = @"Objective-C/UIKit Demo";
    self.subtitleLabel.textColor = [UIColor colorWithRed:153.0 / 255.0
                                                   green:153.0 / 255.0
                                                    blue:153.0 / 255.0
                                                   alpha:1.0];
    self.subtitleLabel.font = [UIFont systemFontOfSize:14.0 weight:UIFontWeightRegular];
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
