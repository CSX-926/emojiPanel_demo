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



@interface collectEmojiPanelCell : UICollectionViewCell
// 配置面板表情的方法
- (void)configWithEmojis:(NSArray<emojiItem*> *)items;

@end


#endif /* collectEmojiPanelCell_h */
