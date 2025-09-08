//
//  emojiPanelModel.m
//  emojiPanel_demo
//
//  Created by chensixin on 2025/9/8.
//

#import "emojiPanelModel.h"

@implementation emojiItem

@end



@implementation emojiPanelModel

+ (NSDictionary *)modelContainerPropertyGenericClass{
    return @{
        @"systemsEmojis": [emojiItem class],
        @"huohuaCustomEmojis": [emojiItem class],
        @"collectEmojis": [emojiItem class],
    };
}

@end

