#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface DASettingCardView : UIView

@property (nonatomic, strong, readonly) UIStackView *contentStackView;

- (instancetype)initWithContentInsets:(UIEdgeInsets)contentInsets spacing:(CGFloat)spacing;
- (void)addContentView:(UIView *)contentView;

@end

NS_ASSUME_NONNULL_END
