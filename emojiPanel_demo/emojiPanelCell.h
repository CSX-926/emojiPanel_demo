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

@protocol emojiPanelCellDelegate <NSObject>

// 前面的标识参数非常有必要，帮组 viewcontroller 通过这个标识参数区分信息来源
- (void)emojiPanelCell:(id)cell didSelectEmoji:(emojiItem *)emoji;

@end



@interface emojiPanelCell : UICollectionViewCell

@property (nonatomic, weak) id<emojiPanelCellDelegate> delegate;

// 配置面板表情的方法
- (void)configWithEmojis:(NSArray<emojiItem*> *)items;
@end

#endif /* emojiPanelCell_h */
