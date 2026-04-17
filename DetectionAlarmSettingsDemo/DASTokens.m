#import "DASTokens.h"

@implementation DASTokens

+ (UIColor *)backgroundColor {
    return [self colorWithHex:0xF5F7FA];
}

+ (UIColor *)primaryColor {
    return [self colorWithHex:0x0099FF];
}

+ (UIColor *)primaryPressedColor {
    return [self colorWithHex:0x0089E5];
}

+ (UIColor *)textPrimaryColor {
    return [self colorWithHex:0x101010];
}

+ (UIColor *)textSecondaryColor {
    return [self colorWithHex:0x999999];
}

+ (UIColor *)disabledColor {
    return [self colorWithHex:0xC9CED6];
}

+ (UIColor *)cardColor {
    return UIColor.whiteColor;
}

+ (UIFont *)navigationTitleFont {
    return [self pingFangFontWithSize:16.0 weight:UIFontWeightSemibold preferredName:@"PingFangSC-Semibold"];
}

+ (UIFont *)heroTitleFont {
    return [self pingFangFontWithSize:20.0 weight:UIFontWeightSemibold preferredName:@"PingFangSC-Semibold"];
}

+ (UIFont *)listTitleFont {
    return [self pingFangFontWithSize:15.0 weight:UIFontWeightRegular preferredName:@"PingFangSC-Regular"];
}

+ (UIFont *)descriptionFont {
    return [self pingFangFontWithSize:12.0 weight:UIFontWeightRegular preferredName:@"PingFangSC-Regular"];
}

+ (UIFont *)bodyFont {
    return [self pingFangFontWithSize:14.0 weight:UIFontWeightRegular preferredName:@"PingFangSC-Regular"];
}

+ (UIColor *)colorWithHex:(NSUInteger)hex {
    CGFloat red = ((hex >> 16) & 0xFF) / 255.0;
    CGFloat green = ((hex >> 8) & 0xFF) / 255.0;
    CGFloat blue = (hex & 0xFF) / 255.0;
    return [UIColor colorWithRed:red green:green blue:blue alpha:1.0];
}

+ (UIFont *)pingFangFontWithSize:(CGFloat)size weight:(UIFontWeight)weight preferredName:(NSString *)preferredName {
    UIFont *font = [UIFont fontWithName:preferredName size:size];
    return font ?: [UIFont systemFontOfSize:size weight:weight];
}

@end
