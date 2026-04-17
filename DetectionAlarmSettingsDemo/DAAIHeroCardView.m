#import "DAAIHeroCardView.h"
#import "DASTokens.h"

@interface DAAIHeroCardView ()

@property (nonatomic, strong) CAGradientLayer *backgroundGradientLayer;
@property (nonatomic, strong) CAGradientLayer *buttonGradientLayer;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *descriptionLabel;
@property (nonatomic, strong) UIView *renewButtonView;
@property (nonatomic, strong) UILabel *buttonTitleLabel;
@property (nonatomic, strong) UIView *illustrationView;

@end

@implementation DAAIHeroCardView

- (instancetype)initWithData:(NSDictionary<NSString *, NSString *> *)data {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        [self configureView];
        [self configureContentWithData:data];
        [self setupConstraints];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.backgroundGradientLayer.frame = self.bounds;
    self.buttonGradientLayer.frame = self.renewButtonView.bounds;
}

- (void)configureView {
    self.translatesAutoresizingMaskIntoConstraints = NO;
    self.layer.cornerRadius = 16.0;
    self.layer.masksToBounds = YES;

    self.backgroundGradientLayer = [CAGradientLayer layer];
    self.backgroundGradientLayer.colors = @[
        (id)[UIColor colorWithRed:231.0 / 255.0 green:240.0 / 255.0 blue:255.0 / 255.0 alpha:1.0].CGColor,
        (id)[UIColor colorWithRed:227.0 / 255.0 green:237.0 / 255.0 blue:255.0 / 255.0 alpha:1.0].CGColor
    ];
    self.backgroundGradientLayer.startPoint = CGPointMake(0.0, 0.5);
    self.backgroundGradientLayer.endPoint = CGPointMake(1.0, 0.5);
    [self.layer insertSublayer:self.backgroundGradientLayer atIndex:0];

    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.titleLabel.textColor = DASTokens.primaryColor;
    self.titleLabel.font = DASTokens.heroTitleFont;
    [self addSubview:self.titleLabel];

    self.descriptionLabel = [[UILabel alloc] init];
    self.descriptionLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.descriptionLabel.textColor = DASTokens.primaryPressedColor;
    self.descriptionLabel.font = DASTokens.descriptionFont;
    self.descriptionLabel.numberOfLines = 3;
    self.descriptionLabel.alpha = 0.7;
    [self addSubview:self.descriptionLabel];

    self.renewButtonView = [[UIView alloc] init];
    self.renewButtonView.translatesAutoresizingMaskIntoConstraints = NO;
    self.renewButtonView.layer.cornerRadius = 14.5;
    self.renewButtonView.layer.masksToBounds = YES;
    [self addSubview:self.renewButtonView];

    self.buttonGradientLayer = [CAGradientLayer layer];
    self.buttonGradientLayer.colors = @[
        (id)[UIColor colorWithRed:54.0 / 255.0 green:191.0 / 255.0 blue:255.0 / 255.0 alpha:1.0].CGColor,
        (id)[UIColor colorWithRed:90.0 / 255.0 green:140.0 / 255.0 blue:255.0 / 255.0 alpha:1.0].CGColor
    ];
    self.buttonGradientLayer.startPoint = CGPointMake(0.0, 0.5);
    self.buttonGradientLayer.endPoint = CGPointMake(1.0, 0.5);
    [self.renewButtonView.layer insertSublayer:self.buttonGradientLayer atIndex:0];

    self.buttonTitleLabel = [[UILabel alloc] init];
    self.buttonTitleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.buttonTitleLabel.textColor = UIColor.whiteColor;
    self.buttonTitleLabel.font = [UIFont systemFontOfSize:12.0 weight:UIFontWeightMedium];
    self.buttonTitleLabel.alpha = 0.9;
    [self.renewButtonView addSubview:self.buttonTitleLabel];

    self.illustrationView = [[UIView alloc] init];
    self.illustrationView.translatesAutoresizingMaskIntoConstraints = NO;
    self.illustrationView.userInteractionEnabled = NO;
    [self addSubview:self.illustrationView];
    [self buildIllustration];
}

- (void)configureContentWithData:(NSDictionary<NSString *, NSString *> *)data {
    self.titleLabel.text = data[@"title"];
    self.descriptionLabel.text = data[@"description"];
    self.buttonTitleLabel.text = data[@"buttonTitle"];
}

- (void)setupConstraints {
    [NSLayoutConstraint activateConstraints:@[
        [self.titleLabel.leadingAnchor constraintEqualToAnchor:self.leadingAnchor constant:18.0],
        [self.titleLabel.topAnchor constraintEqualToAnchor:self.topAnchor constant:18.0],
        [self.titleLabel.trailingAnchor constraintLessThanOrEqualToAnchor:self.illustrationView.leadingAnchor constant:-4.0],

        [self.descriptionLabel.leadingAnchor constraintEqualToAnchor:self.titleLabel.leadingAnchor],
        [self.descriptionLabel.topAnchor constraintEqualToAnchor:self.titleLabel.bottomAnchor constant:6.0],
        [self.descriptionLabel.trailingAnchor constraintEqualToAnchor:self.illustrationView.leadingAnchor constant:-8.0],

        [self.renewButtonView.leadingAnchor constraintEqualToAnchor:self.titleLabel.leadingAnchor],
        [self.renewButtonView.topAnchor constraintEqualToAnchor:self.descriptionLabel.bottomAnchor constant:8.0],
        [self.renewButtonView.widthAnchor constraintEqualToConstant:72.0],
        [self.renewButtonView.heightAnchor constraintEqualToConstant:29.0],

        [self.buttonTitleLabel.centerXAnchor constraintEqualToAnchor:self.renewButtonView.centerXAnchor],
        [self.buttonTitleLabel.centerYAnchor constraintEqualToAnchor:self.renewButtonView.centerYAnchor],

        [self.illustrationView.trailingAnchor constraintEqualToAnchor:self.trailingAnchor constant:-8.0],
        [self.illustrationView.centerYAnchor constraintEqualToAnchor:self.centerYAnchor constant:4.0],
        [self.illustrationView.widthAnchor constraintEqualToConstant:142.0],
        [self.illustrationView.heightAnchor constraintEqualToConstant:112.0]
    ]];
}

- (void)buildIllustration {
    UIView *baseGlow = [self roundedViewWithColor:[UIColor colorWithRed:110.0 / 255.0 green:177.0 / 255.0 blue:255.0 / 255.0 alpha:0.18]
                                     cornerRadius:36.0];
    baseGlow.translatesAutoresizingMaskIntoConstraints = NO;
    [self.illustrationView addSubview:baseGlow];

    UIView *platform = [self roundedViewWithColor:[UIColor colorWithRed:117.0 / 255.0 green:181.0 / 255.0 blue:255.0 / 255.0 alpha:0.35]
                                     cornerRadius:12.0];
    platform.translatesAutoresizingMaskIntoConstraints = NO;
    platform.transform = CGAffineTransformMakeRotation(-0.12);
    [self.illustrationView addSubview:platform];

    UIView *tower = [self roundedViewWithColor:[UIColor colorWithRed:0.0 green:153.0 / 255.0 blue:1.0 alpha:0.88]
                                  cornerRadius:8.0];
    tower.translatesAutoresizingMaskIntoConstraints = NO;
    [self.illustrationView addSubview:tower];

    UIView *panel = [self roundedViewWithColor:[UIColor colorWithRed:224.0 / 255.0 green:245.0 / 255.0 blue:255.0 / 255.0 alpha:0.95]
                                  cornerRadius:6.0];
    panel.translatesAutoresizingMaskIntoConstraints = NO;
    [self.illustrationView addSubview:panel];

    UILabel *aiLabel = [[UILabel alloc] init];
    aiLabel.translatesAutoresizingMaskIntoConstraints = NO;
    aiLabel.text = @"AI";
    aiLabel.textColor = DASTokens.primaryColor;
    aiLabel.font = [UIFont systemFontOfSize:14.0 weight:UIFontWeightBold];
    [panel addSubview:aiLabel];

    UIView *accentOne = [self roundedViewWithColor:[UIColor colorWithRed:79.0 / 255.0 green:218.0 / 255.0 blue:150.0 / 255.0 alpha:0.9]
                                      cornerRadius:2.0];
    accentOne.translatesAutoresizingMaskIntoConstraints = NO;
    [self.illustrationView addSubview:accentOne];

    UIView *accentTwo = [self roundedViewWithColor:[UIColor colorWithRed:83.0 / 255.0 green:126.0 / 255.0 blue:255.0 / 255.0 alpha:0.75]
                                      cornerRadius:2.0];
    accentTwo.translatesAutoresizingMaskIntoConstraints = NO;
    [self.illustrationView addSubview:accentTwo];

    [NSLayoutConstraint activateConstraints:@[
        [baseGlow.centerXAnchor constraintEqualToAnchor:self.illustrationView.centerXAnchor constant:4.0],
        [baseGlow.centerYAnchor constraintEqualToAnchor:self.illustrationView.centerYAnchor constant:4.0],
        [baseGlow.widthAnchor constraintEqualToConstant:108.0],
        [baseGlow.heightAnchor constraintEqualToConstant:72.0],

        [platform.leadingAnchor constraintEqualToAnchor:self.illustrationView.leadingAnchor constant:20.0],
        [platform.bottomAnchor constraintEqualToAnchor:self.illustrationView.bottomAnchor constant:-14.0],
        [platform.widthAnchor constraintEqualToConstant:100.0],
        [platform.heightAnchor constraintEqualToConstant:40.0],

        [tower.centerXAnchor constraintEqualToAnchor:platform.centerXAnchor constant:14.0],
        [tower.bottomAnchor constraintEqualToAnchor:platform.topAnchor constant:9.0],
        [tower.widthAnchor constraintEqualToConstant:40.0],
        [tower.heightAnchor constraintEqualToConstant:62.0],

        [panel.centerXAnchor constraintEqualToAnchor:tower.centerXAnchor],
        [panel.centerYAnchor constraintEqualToAnchor:tower.centerYAnchor],
        [panel.widthAnchor constraintEqualToConstant:28.0],
        [panel.heightAnchor constraintEqualToConstant:32.0],

        [aiLabel.centerXAnchor constraintEqualToAnchor:panel.centerXAnchor],
        [aiLabel.centerYAnchor constraintEqualToAnchor:panel.centerYAnchor],

        [accentOne.leadingAnchor constraintEqualToAnchor:tower.trailingAnchor constant:6.0],
        [accentOne.topAnchor constraintEqualToAnchor:tower.topAnchor constant:10.0],
        [accentOne.widthAnchor constraintEqualToConstant:4.0],
        [accentOne.heightAnchor constraintEqualToConstant:28.0],

        [accentTwo.leadingAnchor constraintEqualToAnchor:accentOne.trailingAnchor constant:5.0],
        [accentTwo.topAnchor constraintEqualToAnchor:tower.topAnchor constant:18.0],
        [accentTwo.widthAnchor constraintEqualToConstant:4.0],
        [accentTwo.heightAnchor constraintEqualToConstant:22.0]
    ]];
}

- (UIView *)roundedViewWithColor:(UIColor *)color cornerRadius:(CGFloat)cornerRadius {
    UIView *view = [[UIView alloc] init];
    view.backgroundColor = color;
    view.layer.cornerRadius = cornerRadius;
    view.layer.masksToBounds = YES;
    return view;
}

@end
