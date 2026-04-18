#import <UIKit/UIKit.h>
#import "DASettingSwitchView.h"

typedef NS_ENUM(NSInteger, DASettingsTableViewCellAccessoryType) {
    DASettingsTableViewCellAccessoryTypeNone,
    DASettingsTableViewCellAccessoryTypeSwitch,
    DASettingsTableViewCellAccessoryTypeArrow
};

NS_ASSUME_NONNULL_BEGIN

@interface DASettingsTableViewCell : UITableViewCell

@property (nonatomic, strong, readonly, nullable) DASettingSwitchView *switchView;

- (void)configureWithTitle:(NSString *)title
                  subtitle:(nullable NSString *)subtitle
             accessoryType:(DASettingsTableViewCellAccessoryType)accessoryType
                detailView:(nullable UIView *)detailView;

@end

NS_ASSUME_NONNULL_END
