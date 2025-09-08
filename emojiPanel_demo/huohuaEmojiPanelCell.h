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

@interface huohuaEmojiPanelCell : UICollectionViewCell

// 配置面板表情的方法
- (void)configWithEmojis:(NSArray<emojiItem*> *)items;
@end


#endif /* huohuaEmojiPanelCell_h */
