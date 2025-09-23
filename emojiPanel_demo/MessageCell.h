//
//  MessageCell.h
//  emojiPanel_demo
//
//  Created by chensixin on 2025/9/21.
//

#import <UIKit/UIKit.h>
#import "MessageModel.h"


@interface MessageCell : UITableViewCell

- (void)configureWithMessage:(MessageModel *)message;

@end
