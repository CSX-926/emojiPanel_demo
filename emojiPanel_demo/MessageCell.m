//
//  MessageCell.m
//  emojiPanel_demo
// 
//  Created by chensixin on 2025/9/21.
//


#import "MessageCell.h"
#import "MessageModel.h"

@interface MessageCell()

@property (nonatomic, strong) UILabel *messageLabel;
@property (nonatomic, strong) UIImageView *messageImageView;

@end



@implementation MessageCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    
    if (self) {
        [self setupLayout];
    }
    
    return self;
}

- (void) setupLayout{
    self.messageLabel = [[UILabel alloc] initWithFrame:CGRectZero];
    // 自动换行
    self.messageLabel.numberOfLines = 0;
    [self.contentView addSubview:self.messageLabel];
    
    self.messageLabel.translatesAutoresizingMaskIntoConstraints = NO;
    [NSLayoutConstraint activateConstraints:@[
        [self.messageLabel.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:6],
        [self.messageLabel.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:16],
        [self.messageLabel.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-16]
    ]];
    
    
    
    self.messageImageView = [[UIImageView alloc] initWithFrame:CGRectZero];
    self.messageImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self.contentView addSubview:self.messageImageView];
    self.messageImageView.translatesAutoresizingMaskIntoConstraints = NO;
    [NSLayoutConstraint activateConstraints:@[
        [self.messageImageView.topAnchor constraintEqualToAnchor:self.messageLabel.bottomAnchor constant:6],
        [self.messageImageView.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-6]
    ]];
    
}




- (void)configureWithMessage:(MessageModel *)message {
   
    if(message.type == messageEmojiType){
        self.messageImageView.image = message.image;
        self.messageLabel.text = message.messageText;
    }else if (message.type == messageTextType){
        self.messageLabel.text = message.messageText;
        self.messageImageView.image = nil;
    }
    
}

@end
