#import "DASettingListItemView.h"
#import "DAAccessoryArrowView.h"
#import "DASTokens.h"

@interface DASettingListItemView ()

@property (nonatomic, strong) UIStackView *rootStackView;
@property (nonatomic, strong) UIStackView *textStackView;
@property (nonatomic, strong) UIView *rowView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *descriptionLabel;
@property (nonatomic, strong, readwrite, nullable) DASettingSwitchView *switchView;
@property (nonatomic, strong, nullable) UIView *detailContentView;

@end

@implementation DASettingListItemView

- (instancetype)initWithTitle:(NSString *)title
                  description:(nullable NSString *)description
                accessoryType:(DASettingListItemAccessoryType)accessoryType {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        [self configureViewWithTitle:title description:description accessoryType:accessoryType];
    }
    return self;
}

- (void)setDetailContentView:(nullable UIView *)detailContentView {
    if (_detailContentView) {
        [self.rootStackView removeArrangedSubview:_detailContentView];
        [_detailContentView removeFromSuperview];
    }

    _detailContentView = detailContentView;
    if (detailContentView) {
        [self.rootStackView addArrangedSubview:detailContentView];
    }
}

- (void)configureViewWithTitle:(NSString *)title
                   description:(nullable NSString *)description
                 accessoryType:(DASettingListItemAccessoryType)accessoryType {
    self.translatesAutoresizingMaskIntoConstraints = NO;

    self.rootStackView = [[UIStackView alloc] init];
    self.rootStackView.translatesAutoresizingMaskIntoConstraints = NO;
    self.rootStackView.axis = UILayoutConstraintAxisVertical;
    self.rootStackView.spacing = 12.0;
    [self addSubview:self.rootStackView];

    self.rowView = [[UIView alloc] init];
    self.rowView.translatesAutoresizingMaskIntoConstraints = NO;
    [self.rootStackView addArrangedSubview:self.rowView];

    self.textStackView = [[UIStackView alloc] init];
    self.textStackView.translatesAutoresizingMaskIntoConstraints = NO;
    self.textStackView.axis = UILayoutConstraintAxisVertical;
    self.textStackView.spacing = 5.0;
    [self.rowView addSubview:self.textStackView];

    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.text = title;
    self.titleLabel.textColor = DASTokens.textPrimaryColor;
    self.titleLabel.font = DASTokens.listTitleFont;
    [self.textStackView addArrangedSubview:self.titleLabel];

    if (description.length > 0) {
        self.descriptionLabel = [[UILabel alloc] init];
        self.descriptionLabel.text = description;
        self.descriptionLabel.textColor = DASTokens.textSecondaryColor;
        self.descriptionLabel.font = DASTokens.descriptionFont;
        self.descriptionLabel.numberOfLines = 0;
        [self.textStackView addArrangedSubview:self.descriptionLabel];
    }

    UIView *accessoryView = [self accessoryViewForType:accessoryType];
    if (accessoryView) {
        [self.rowView addSubview:accessoryView];
    }

    NSMutableArray<NSLayoutConstraint *> *constraints = [@[
        [self.rootStackView.topAnchor constraintEqualToAnchor:self.topAnchor],
        [self.rootStackView.leadingAnchor constraintEqualToAnchor:self.leadingAnchor],
        [self.rootStackView.trailingAnchor constraintEqualToAnchor:self.trailingAnchor],
        [self.rootStackView.bottomAnchor constraintEqualToAnchor:self.bottomAnchor],

        [self.rowView.heightAnchor constraintGreaterThanOrEqualToConstant:22.0],
        [self.textStackView.leadingAnchor constraintEqualToAnchor:self.rowView.leadingAnchor],
        [self.textStackView.topAnchor constraintEqualToAnchor:self.rowView.topAnchor],
        [self.textStackView.bottomAnchor constraintEqualToAnchor:self.rowView.bottomAnchor]
    ] mutableCopy];

    if (accessoryView) {
        [constraints addObjectsFromArray:@[
            [self.textStackView.trailingAnchor constraintLessThanOrEqualToAnchor:accessoryView.leadingAnchor constant:-12.0],
            [accessoryView.trailingAnchor constraintEqualToAnchor:self.rowView.trailingAnchor],
            [accessoryView.centerYAnchor constraintEqualToAnchor:self.rowView.centerYAnchor]
        ]];
    } else {
        [constraints addObject:[self.textStackView.trailingAnchor constraintEqualToAnchor:self.rowView.trailingAnchor]];
    }

    [NSLayoutConstraint activateConstraints:constraints];
}

- (nullable UIView *)accessoryViewForType:(DASettingListItemAccessoryType)accessoryType {
    switch (accessoryType) {
        case DASettingListItemAccessoryTypeSwitch:
            self.switchView = [[DASettingSwitchView alloc] initWithOn:NO];
            return self.switchView;
        case DASettingListItemAccessoryTypeArrow:
            return [[DAAccessoryArrowView alloc] init];
        case DASettingListItemAccessoryTypeNone:
            return nil;
    }
}

@end
