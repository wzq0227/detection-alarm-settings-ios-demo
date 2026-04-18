#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class DAMultiCameraDetailViewController;

@protocol DAMultiCameraDetailViewControllerDelegate <NSObject>

- (void)multiCameraDetailViewController:(DAMultiCameraDetailViewController *)viewController
              didUpdateCameraSelections:(NSArray<NSDictionary<NSString *, id> *> *)cameraItems;

@end

@interface DAMultiCameraDetailViewController : UIViewController

@property (nonatomic, weak, nullable) id<DAMultiCameraDetailViewControllerDelegate> delegate;

- (instancetype)initWithCameraItems:(NSArray<NSDictionary<NSString *, id> *> *)cameraItems
                  enabledDetections:(NSArray<NSString *> *)enabledDetections NS_DESIGNATED_INITIALIZER;
- (instancetype)initWithNibName:(nullable NSString *)nibNameOrNil
                         bundle:(nullable NSBundle *)nibBundleOrNil NS_UNAVAILABLE;
- (instancetype)initWithCoder:(NSCoder *)coder NS_UNAVAILABLE;

@end

NS_ASSUME_NONNULL_END
