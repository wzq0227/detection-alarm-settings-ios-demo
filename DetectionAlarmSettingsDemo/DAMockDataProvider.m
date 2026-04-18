#import "DAMockDataProvider.h"

@implementation DAMockDataProvider

+ (NSDictionary<NSString *, id> *)alarmSettingData {
    return @{
        @"pageTitle": @"侦测报警设置",
        @"aiCard": @{
            @"title": @"AI智能分析",
            @"description": @"依托deepseek大模型技术，智能解析告警消息，全面呈现家中动态,助您及时发现异常。",
            @"buttonTitle": @"立即续费"
        },
        @"aiAnalysis": @{
            @"title": @"AI智能分析开关",
            @"description": @"将对报警图片进行AI智能内容识别",
            @"enabled": @NO
        },
        @"detections": @[
            @{@"key": @"human", @"title": @"人形侦测", @"enabled": @NO},
            @{@"key": @"motion", @"title": @"移动侦测开关", @"enabled": @NO},
            @{@"key": @"vehicle", @"title": @"车型侦测", @"enabled": @NO},
            @{@"key": @"sound", @"title": @"声音侦测", @"enabled": @NO}
        ],
        @"multiCamera": @{
            @"title": @"多镜头侦测开关",
            @"description": @"支持为不同镜头分别开启智能侦测",
            @"activeLabel": @"已生效",
            @"emptyTitle": @"请选择镜头",
            @"cameras": @[
                @{@"key": @"gun", @"title": @"枪机", @"selected": @YES},
                @{@"key": @"zoom", @"title": @"变焦球机", @"selected": @YES},
                @{@"key": @"left", @"title": @"左球机", @"selected": @YES},
                @{@"key": @"right", @"title": @"右球机", @"selected": @YES}
            ],
            @"enabledDetections": @[@"人形侦测", @"声音侦测", @"移动侦测", @"车型侦测"]
        }
    };
}

@end
