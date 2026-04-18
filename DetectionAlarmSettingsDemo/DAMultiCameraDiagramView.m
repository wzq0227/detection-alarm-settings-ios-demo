#import "DAMultiCameraDiagramView.h"
#import "DASTokens.h"
#import <Masonry/Masonry.h>

@interface DAMultiCameraDiagramView ()

@property (nonatomic, copy) NSArray<NSString *> *cameraNames;

@end

@implementation DAMultiCameraDiagramView

- (instancetype)initWithCameraNames:(NSArray<NSString *> *)cameraNames {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        _cameraNames = [cameraNames copy];
        [self setupViews];
    }
    return self;
}

- (void)setupViews {
    self.backgroundColor = UIColor.clearColor;

    UIView *deviceView = [[UIView alloc] init];
    deviceView.backgroundColor = [UIColor colorWithRed:225.0 / 255.0 green:237.0 / 255.0 blue:248.0 / 255.0 alpha:1.0];
    deviceView.layer.cornerRadius = 28.0;
    deviceView.layer.masksToBounds = YES;
    [self addSubview:deviceView];

    NSArray<NSValue *> *circleOffsets = @[
        [NSValue valueWithCGPoint:CGPointMake(0.0, -42.0)],
        [NSValue valueWithCGPoint:CGPointMake(0.0, 42.0)],
        [NSValue valueWithCGPoint:CGPointMake(55.0, 0.0)],
        [NSValue valueWithCGPoint:CGPointMake(-55.0, 0.0)]
    ];

    for (NSValue *offsetValue in circleOffsets) {
        CGPoint offset = offsetValue.CGPointValue;
        UIView *lensView = [[UIView alloc] init];
        lensView.backgroundColor = UIColor.whiteColor;
        lensView.layer.cornerRadius = 30.0;
        lensView.layer.shadowColor = DASTokens.primaryColor.CGColor;
        lensView.layer.shadowOpacity = 0.12;
        lensView.layer.shadowRadius = 8.0;
        lensView.layer.shadowOffset = CGSizeMake(0.0, 3.0);
        [self addSubview:lensView];

        UIView *innerView = [[UIView alloc] init];
        innerView.backgroundColor = [UIColor colorWithRed:0.0 green:153.0 / 255.0 blue:1.0 alpha:0.14];
        innerView.layer.cornerRadius = 16.0;
        [lensView addSubview:innerView];

        [lensView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(self).offset(offset.x);
            make.centerY.equalTo(self).offset(offset.y);
            make.width.height.mas_equalTo(60.0);
        }];
        [innerView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.center.equalTo(lensView);
            make.width.height.mas_equalTo(32.0);
        }];
    }

    [deviceView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self);
        make.width.mas_equalTo(142.0);
        make.height.mas_equalTo(160.0);
    }];

    [self addLabelAtIndex:0 fallback:@"枪机" offset:CGPointMake(75.0, -66.0)];
    [self addLabelAtIndex:1 fallback:@"变焦球机" offset:CGPointMake(90.0, 66.0)];
    [self addLabelAtIndex:2 fallback:@"左球机" offset:CGPointMake(120.0, -40.0)];
    [self addLabelAtIndex:3 fallback:@"右球机" offset:CGPointMake(-120.0, -40.0)];
}

- (void)addLabelAtIndex:(NSUInteger)index fallback:(NSString *)fallback offset:(CGPoint)offset {
    UILabel *label = [[UILabel alloc] init];
    label.text = index < self.cameraNames.count ? self.cameraNames[index] : fallback;
    label.textColor = DASTokens.textPrimaryColor;
    label.font = DASTokens.descriptionFont;
    [self addSubview:label];

    [label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self).offset(offset.x);
        make.centerY.equalTo(self).offset(offset.y);
    }];
}

@end
