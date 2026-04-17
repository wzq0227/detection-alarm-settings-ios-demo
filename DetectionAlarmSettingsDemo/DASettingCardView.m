#import "DASettingCardView.h"
#import "DASTokens.h"

@interface DASettingCardView ()

@property (nonatomic, assign) UIEdgeInsets contentInsets;
@property (nonatomic, strong, readwrite) UIStackView *contentStackView;

@end

@implementation DASettingCardView

- (instancetype)initWithContentInsets:(UIEdgeInsets)contentInsets spacing:(CGFloat)spacing {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        _contentInsets = contentInsets;
        [self configureViewWithSpacing:spacing];
    }
    return self;
}

- (instancetype)initWithFrame:(CGRect)frame {
    return [self initWithContentInsets:UIEdgeInsetsMake(16.0, 16.0, 16.0, 16.0) spacing:12.0];
}

- (void)addContentView:(UIView *)contentView {
    [self.contentStackView addArrangedSubview:contentView];
}

- (void)configureViewWithSpacing:(CGFloat)spacing {
    self.translatesAutoresizingMaskIntoConstraints = NO;
    self.backgroundColor = DASTokens.cardColor;
    self.layer.cornerRadius = 12.0;
    self.layer.masksToBounds = YES;

    self.contentStackView = [[UIStackView alloc] init];
    self.contentStackView.translatesAutoresizingMaskIntoConstraints = NO;
    self.contentStackView.axis = UILayoutConstraintAxisVertical;
    self.contentStackView.spacing = spacing;
    [self addSubview:self.contentStackView];

    [NSLayoutConstraint activateConstraints:@[
        [self.contentStackView.topAnchor constraintEqualToAnchor:self.topAnchor constant:self.contentInsets.top],
        [self.contentStackView.leadingAnchor constraintEqualToAnchor:self.leadingAnchor constant:self.contentInsets.left],
        [self.contentStackView.trailingAnchor constraintEqualToAnchor:self.trailingAnchor constant:-self.contentInsets.right],
        [self.contentStackView.bottomAnchor constraintEqualToAnchor:self.bottomAnchor constant:-self.contentInsets.bottom]
    ]];
}

@end
