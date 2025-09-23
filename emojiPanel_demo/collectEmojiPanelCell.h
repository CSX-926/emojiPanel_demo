//
//  collectEmojiPanelCell.h
//  emojiPanel_demo
//
//  Created by chensixin on 2025/9/5.
//

#ifndef collectEmojiPanelCell_h
#define collectEmojiPanelCell_h

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "emojiPanelModel.h"

@protocol collectEmojiPanelCellDelegate <NSObject>

// 前面的标识参数非常有必要，帮组 viewcontroller 通过这个标识参数区分信息来源
- (void)collectEmojiPanelCell:(id)cell didSelectEmoji:(emojiItem *)emoji;

@end


@interface collectEmojiPanelCell : UICollectionViewCell
//
@property(nonatomic, weak) id<collectEmojiPanelCellDelegate> delegate;

// 配置面板表情的方法
- (void)configWithEmojis:(NSArray<emojiItem*> *)items;

@end


#endif /* collectEmojiPanelCell_h */
