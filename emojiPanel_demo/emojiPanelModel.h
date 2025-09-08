//
//  emojiPanelModel.h
//  emojiPanel_demo
//
//  Created by chensixin on 2025/9/8.
//

#import <Foundation/Foundation.h>


@interface emojiItem : NSObject

@property(nonatomic, copy) NSString *desc;
@property(nonatomic, copy) NSString *value; // 系统的表情就，自定的这个作为路径

@end



@interface emojiPanelModel : NSObject
// 定义三个数组
// 系统的 emojis
@property (nonatomic, strong) NSArray<emojiItem*> *systemsEmojis;
// 
@property (nonatomic, strong) NSArray<emojiItem*> *huohuaCustomEmojis;
// 
@property (nonatomic, strong) NSArray<emojiItem*> *collectEmojis;

@end
