#import <UIKit/UIKit.h>
#import "DASettingSwitchView.h"

typedef NS_ENUM(NSInteger, DASettingListItemAccessoryType) {
    DASettingListItemAccessoryTypeNone,
    DASettingListItemAccessoryTypeSwitch,
    DASettingListItemAccessoryTypeArrow
};

NS_ASSUME_NONNULL_BEGIN

@interface DASettingListItemView : UIView

@property (nonatomic, strong, readonly, nullable) DASettingSwitchView *switchView;

- (instancetype)initWithTitle:(NSString *)title
                  description:(nullable NSString *)description
                accessoryType:(DASettingListItemAccessoryType)accessoryType;
- (void)setDetailContentView:(nullable UIView *)detailContentView;

@end

NS_ASSUME_NONNULL_END
