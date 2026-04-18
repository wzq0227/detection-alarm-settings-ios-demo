#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface DASettingSwitchView : UIControl

@property (nonatomic, assign, getter=isOn) BOOL on;

- (instancetype)initWithOn:(BOOL)on;
- (void)setOn:(BOOL)on animated:(BOOL)animated;

@end

NS_ASSUME_NONNULL_END
