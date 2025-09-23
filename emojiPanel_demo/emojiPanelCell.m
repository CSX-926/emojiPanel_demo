//
//  emojiPanelCell.m
//  emojiPanel_demo
//
//  Created by chensixin on 2025/9/4.
//

/*
    
 */

#import "emojiPanelCell.h"
#import "emojiPanelModel.h"
static NSString *const indentifier_emojiCell = @"emojiCell";
static NSString *const indentifier_huohuaEmojiCell = @"huohuaEmojiCell";
static NSString *const indentifier_collectEmojiCell = @"collectEmojiCell";

@interface emojiPanelCell()<UICollectionViewDelegate, UICollectionViewDataSource>

// 每个 cell 里面存放具体每个表情包cell 的 collectionView
@property (nonatomic, strong) UICollectionView *emojiCollectionView;
// 布局对象
@property (nonatomic, strong) UICollectionViewFlowLayout *layout;
// 
@property (nonatomic, strong) NSArray<emojiItem *> *EmojiItems;

@end




@implementation emojiPanelCell

// 初始化，
- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        // 1. 初始化 layout
        [self setupLayout];
        // 2. 初始化 collectionview 
        [self setupCollectionView];
    }
    return self;
}


- (void)setupLayout{
    self.layout = [[UICollectionViewFlowLayout alloc]init];
    self.layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    self.layout.itemSize = CGSizeMake(44, 44);
//    self.layout.minimumLineSpacing = 8;
//    self.layout.minimumInteritemSpacing = 8;
    self.layout.sectionInset = UIEdgeInsetsMake(10, 10, 10, 10);
}

- (void)setupCollectionView{
    self.emojiCollectionView = [[UICollectionView alloc]initWithFrame:CGRectZero collectionViewLayout:self.layout];
    
    self.emojiCollectionView.frame = self.contentView.bounds;
//    NSLog(@" 1 self.contentView.bounds = %@", NSStringFromCGRect(self.contentView.bounds));
    
//    self.emojiCollectionView.backgroundColor = [UIColor systemOrangeColor];
    self.emojiCollectionView.alwaysBounceVertical = YES;
    
    self.emojiCollectionView.delegate = self;
    self.emojiCollectionView.dataSource = self;
    [self.emojiCollectionView registerClass:[UICollectionViewCell class] forCellWithReuseIdentifier:indentifier_emojiCell];

    
    [self.contentView addSubview:self.emojiCollectionView];
    
}


// todo：就把下层传过来的数据，配置到属性中
-(void)configWithEmojis:(NSArray<emojiItem *> *)items{
    // 数据验证
    if(items == nil || items.count == 0){
        self.EmojiItems = @[];
    } else {
        self.EmojiItems = items;
    }
    
    [self.emojiCollectionView reloadData];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.emojiCollectionView.frame = self.contentView.bounds;
}



#pragma mark - 数据源方法

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.EmojiItems.count;
}


// 设置数据
- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    
    UICollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:indentifier_emojiCell forIndexPath:indexPath];
    
    // 删除上一次的 cell 视图
    for(UIView *sub in cell.contentView.subviews){
        [sub removeFromSuperview];
    }

    
    // 设置每个 cell
    //     创建初始化 label
    UILabel *lab = [[UILabel alloc]initWithFrame:cell.contentView.bounds];
    lab.textAlignment = NSTextAlignmentCenter;
    lab.font = [UIFont systemFontOfSize:28];
    //     设置数据
    lab.text = self.EmojiItems[indexPath.item].value;
    [cell.contentView addSubview:lab];
    
    return cell;
}



// 表情包面板中的 collectionview 的 delegate 对象
// collectionview 里面发生点击事件，就是调用这个函数，可以获取到具体点击的 emoji
// 在这个函数里面调用代理函数，将这个 emoji 传出去
- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    // 1. 取出
    emojiItem * theSelectedEmoji = self.EmojiItems[indexPath.item];
    // 2. 调用代理函数，传递
    if([self.delegate respondsToSelector:@selector(emojiPanelCell:didSelectEmoji:)]){
        [self.delegate emojiPanelCell:self didSelectEmoji:theSelectedEmoji];
    }
}



@end
