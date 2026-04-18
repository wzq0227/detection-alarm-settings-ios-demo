#import "DASettingSwitchView.h"
#import "DASTokens.h"

@interface DASettingSwitchView ()

@property (nonatomic, strong) UIView *trackView;
@property (nonatomic, strong) UIView *thumbView;

@end

@implementation DASettingSwitchView

- (instancetype)initWithOn:(BOOL)on {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        _on = on;
        [self configureView];
        [self updateAppearanceAnimated:NO];
    }
    return self;
}

- (CGSize)intrinsicContentSize {
    return CGSizeMake(40.0, 22.0);
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.trackView.frame = self.bounds;
    self.trackView.layer.cornerRadius = CGRectGetHeight(self.trackView.bounds) / 2.0;
    [self layoutThumbAnimated:NO];
}

- (void)setOn:(BOOL)on {
    [self setOn:on animated:NO];
}

- (void)setOn:(BOOL)on animated:(BOOL)animated {
    if (_on == on) {
        return;
    }
    _on = on;
    [self updateAppearanceAnimated:animated];
    [self sendActionsForControlEvents:UIControlEventValueChanged];
}

- (void)configureView {
    self.translatesAutoresizingMaskIntoConstraints = NO;
    self.isAccessibilityElement = YES;
    self.accessibilityTraits = UIAccessibilityTraitButton;

    self.trackView = [[UIView alloc] init];
    self.trackView.userInteractionEnabled = NO;
    [self addSubview:self.trackView];

    self.thumbView = [[UIView alloc] init];
    self.thumbView.userInteractionEnabled = NO;
    self.thumbView.backgroundColor = UIColor.whiteColor;
    self.thumbView.layer.shadowColor = UIColor.blackColor.CGColor;
    self.thumbView.layer.shadowOpacity = 0.08;
    self.thumbView.layer.shadowRadius = 2.0;
    self.thumbView.layer.shadowOffset = CGSizeMake(0.0, 1.0);
    [self addSubview:self.thumbView];

    UITapGestureRecognizer *tapRecognizer = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleTap)];
    [self addGestureRecognizer:tapRecognizer];

    [NSLayoutConstraint activateConstraints:@[
        [self.widthAnchor constraintEqualToConstant:40.0],
        [self.heightAnchor constraintEqualToConstant:22.0]
    ]];
}

- (void)updateAppearanceAnimated:(BOOL)animated {
    void (^updates)(void) = ^{
        self.trackView.backgroundColor = self.isOn ? DASTokens.primaryColor : DASTokens.disabledColor;
        self.accessibilityValue = self.isOn ? @"开启" : @"关闭";
        [self layoutThumbAnimated:NO];
    };

    if (animated) {
        [UIView animateWithDuration:0.18 delay:0 options:UIViewAnimationOptionCurveEaseInOut animations:updates completion:nil];
    } else {
        updates();
    }
}

- (void)layoutThumbAnimated:(BOOL)animated {
    CGFloat thumbSize = 16.0;
    CGFloat x = self.isOn ? CGRectGetWidth(self.bounds) - thumbSize - 3.0 : 3.0;
    CGRect targetFrame = CGRectMake(x, 3.0, thumbSize, thumbSize);
    self.thumbView.layer.cornerRadius = thumbSize / 2.0;

    if (animated) {
        [UIView animateWithDuration:0.18 animations:^{
            self.thumbView.frame = targetFrame;
        }];
    } else {
        self.thumbView.frame = targetFrame;
    }
}

- (void)handleTap {
    [self setOn:!self.isOn animated:YES];
}

@end
