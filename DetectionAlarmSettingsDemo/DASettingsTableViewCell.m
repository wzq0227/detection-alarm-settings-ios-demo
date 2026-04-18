#import "DASettingsTableViewCell.h"
#import "DAAccessoryArrowView.h"
#import "DASTokens.h"
#import <Masonry/Masonry.h>

@interface DASettingsTableViewCell ()

@property (nonatomic, strong) UIView *cardView;
@property (nonatomic, strong) UIView *rowView;
@property (nonatomic, strong) UIStackView *textStackView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *subtitleLabel;
@property (nonatomic, strong, readwrite, nullable) DASettingSwitchView *switchView;
@property (nonatomic, strong, nullable) UIView *currentAccessoryView;
@property (nonatomic, strong, nullable) UIView *detailContentView;

@end

@implementation DASettingsTableViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupViews];
    }
    return self;
}

- (void)setupViews {
    self.selectionStyle = UITableViewCellSelectionStyleNone;
    self.backgroundColor = UIColor.clearColor;
    self.contentView.backgroundColor = UIColor.clearColor;

    self.cardView = [[UIView alloc] init];
    self.cardView.backgroundColor = DASTokens.cardColor;
    self.cardView.layer.cornerRadius = 12.0;
    self.cardView.layer.masksToBounds = YES;
    [self.contentView addSubview:self.cardView];

    self.rowView = [[UIView alloc] init];
    [self.cardView addSubview:self.rowView];

    self.textStackView = [[UIStackView alloc] init];
    self.textStackView.axis = UILayoutConstraintAxisVertical;
    self.textStackView.spacing = 5.0;
    [self.rowView addSubview:self.textStackView];

    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.textColor = DASTokens.textPrimaryColor;
    self.titleLabel.font = DASTokens.listTitleFont;
    [self.textStackView addArrangedSubview:self.titleLabel];

    self.subtitleLabel = [[UILabel alloc] init];
    self.subtitleLabel.textColor = DASTokens.textSecondaryColor;
    self.subtitleLabel.font = DASTokens.descriptionFont;
    self.subtitleLabel.numberOfLines = 0;
    [self.textStackView addArrangedSubview:self.subtitleLabel];

    [self.cardView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentView);
        make.leading.equalTo(self.contentView).offset(12.0);
        make.trailing.equalTo(self.contentView).offset(-12.0);
        make.bottom.equalTo(self.contentView).offset(-10.0);
    }];
}

- (void)configureWithTitle:(NSString *)title
                  subtitle:(nullable NSString *)subtitle
             accessoryType:(DASettingsTableViewCellAccessoryType)accessoryType
                detailView:(nullable UIView *)detailView {
    self.titleLabel.text = title;
    self.subtitleLabel.text = subtitle;
    self.subtitleLabel.hidden = subtitle.length == 0;

    [self.currentAccessoryView removeFromSuperview];
    self.currentAccessoryView = nil;
    self.switchView = nil;

    [self.detailContentView removeFromSuperview];
    self.detailContentView = detailView;

    UIView *accessoryView = [self makeAccessoryViewForType:accessoryType];
    if (accessoryView) {
        self.currentAccessoryView = accessoryView;
        [self.rowView addSubview:accessoryView];
    }

    if (detailView) {
        [self.cardView addSubview:detailView];
    }

    [self.rowView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.cardView).offset(16.0);
        make.leading.equalTo(self.cardView).offset(16.0);
        make.trailing.equalTo(self.cardView).offset(-16.0);
        if (!detailView) {
            make.bottom.equalTo(self.cardView).offset(-16.0);
        }
    }];

    [self.textStackView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.leading.equalTo(self.rowView);
        make.top.equalTo(self.rowView);
        make.bottom.equalTo(self.rowView);
        if (accessoryView) {
            make.trailing.lessThanOrEqualTo(accessoryView.mas_leading).offset(-12.0);
        } else {
            make.trailing.equalTo(self.rowView);
        }
    }];

    if (accessoryView) {
        [accessoryView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.trailing.equalTo(self.rowView);
            make.centerY.equalTo(self.rowView);
        }];
    }

    if (detailView) {
        [detailView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.rowView.mas_bottom).offset(12.0);
            make.leading.equalTo(self.cardView).offset(16.0);
            make.trailing.equalTo(self.cardView).offset(-16.0);
            make.bottom.equalTo(self.cardView).offset(-16.0);
        }];
    }
}

- (nullable UIView *)makeAccessoryViewForType:(DASettingsTableViewCellAccessoryType)accessoryType {
    switch (accessoryType) {
        case DASettingsTableViewCellAccessoryTypeSwitch: {
            DASettingSwitchView *switchView = [[DASettingSwitchView alloc] initWithOn:NO];
            self.switchView = switchView;
            return switchView;
        }
        case DASettingsTableViewCellAccessoryTypeArrow:
            return [[DAAccessoryArrowView alloc] init];
        case DASettingsTableViewCellAccessoryTypeNone:
            return nil;
    }
}

@end
