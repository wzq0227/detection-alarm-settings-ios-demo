#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface DAMultiCameraDiagramView : UIView

- (instancetype)initWithCameraNames:(NSArray<NSString *> *)cameraNames NS_DESIGNATED_INITIALIZER;
- (instancetype)initWithFrame:(CGRect)frame NS_UNAVAILABLE;
- (instancetype)initWithCoder:(NSCoder *)coder NS_UNAVAILABLE;

@end

NS_ASSUME_NONNULL_END
