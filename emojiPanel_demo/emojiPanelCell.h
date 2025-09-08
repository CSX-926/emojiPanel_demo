//
//  emojiPanelCell.h
//  emojiPanel_demo
//
//  Created by chensixin on 2025/9/4.
//

#ifndef emojiPanelCell_h
#define emojiPanelCell_h

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "emojiPanelModel.h"

@interface emojiPanelCell : UICollectionViewCell

// 配置面板表情的方法
- (void)configWithEmojis:(NSArray<emojiItem*> *)items;
@end

#endif /* emojiPanelCell_h */
