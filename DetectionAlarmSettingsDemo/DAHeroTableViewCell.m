#import "DAHeroTableViewCell.h"
#import "DAAIHeroCardView.h"
#import <Masonry/Masonry.h>

@interface DAHeroTableViewCell ()

@property (nonatomic, strong, nullable) DAAIHeroCardView *heroCardView;

@end

@implementation DAHeroTableViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = UIColor.clearColor;
        self.contentView.backgroundColor = UIColor.clearColor;
    }
    return self;
}

- (void)configureWithData:(NSDictionary<NSString *, NSString *> *)data {
    if (self.heroCardView) {
        [self.heroCardView removeFromSuperview];
    }

    DAAIHeroCardView *heroCardView = [[DAAIHeroCardView alloc] initWithData:data];
    self.heroCardView = heroCardView;
    [self.contentView addSubview:heroCardView];

    [heroCardView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentView);
        make.leading.equalTo(self.contentView).offset(12.0);
        make.trailing.equalTo(self.contentView).offset(-12.0);
        make.bottom.equalTo(self.contentView).offset(-10.0);
    }];
}

@end
