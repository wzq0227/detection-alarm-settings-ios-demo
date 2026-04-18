#import "DAAccessoryArrowView.h"
#import "DASTokens.h"

@implementation DAAccessoryArrowView

- (instancetype)init {
    UIImageSymbolConfiguration *configuration = [UIImageSymbolConfiguration configurationWithPointSize:12.0 weight:UIImageSymbolWeightRegular];
    UIImage *image = [[UIImage systemImageNamed:@"chevron.right"] imageWithConfiguration:configuration];
    self = [super initWithImage:image];
    if (self) {
        self.translatesAutoresizingMaskIntoConstraints = NO;
        self.tintColor = DASTokens.disabledColor;
        self.contentMode = UIViewContentModeCenter;
        [NSLayoutConstraint activateConstraints:@[
            [self.widthAnchor constraintEqualToConstant:20.0],
            [self.heightAnchor constraintEqualToConstant:20.0]
        ]];
    }
    return self;
}

@end
