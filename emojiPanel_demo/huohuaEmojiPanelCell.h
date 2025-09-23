//
//  huohuaEmojiPanelCell.h
//  emojiPanel_demo
//
//  Created by chensixin on 2025/9/5.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "emojiPanelModel.h"

#ifndef huohuaEmojiPanelCell_h
#define huohuaEmojiPanelCell_h

@protocol huohuaEmojiPanelCellDelegate <NSObject>

// 前面的标识参数非常有必要，帮组 viewcontroller 通过这个标识参数区分信息来源
- (void)huohuaEmojiPanelCell:(id)cell didSelectEmoji:(emojiItem *)emoji;

@end


@interface huohuaEmojiPanelCell : UICollectionViewCell

@property(nonatomic, weak) id<huohuaEmojiPanelCellDelegate> delegate;

// 配置面板表情的方法
- (void)configWithEmojis:(NSArray<emojiItem*> *)items;
@end


#endif /* huohuaEmojiPanelCell_h */
