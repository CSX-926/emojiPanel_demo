//
//  MessageModel.h
//  emojiPanel_demo
//
//  Created by chensixin on 2025/9/21.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
// 心得：另外写一个这样的model 的好处，使存消息的数据兼容多个不同类型的消息


typedef NS_ENUM(NSInteger, MessageType){
    messageTextType,
    messageEmojiType
    
};


@interface MessageModel : NSObject

@property (nonatomic, assign) MessageType type;
@property (nonatomic, copy) NSString *messageText;
@property (nonatomic, strong) UIImage *image; // 表情包

@end




