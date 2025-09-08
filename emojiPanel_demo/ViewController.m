//
//  ViewController.m
//  emojiPanel_demo
//
//  Created by chensixin on 2025/9/4.
//

#import "ViewController.h"
#import "emojiPanelCell.h"
#import "huohuaEmojiPanelCell.h"
#import "collectEmojiPanelCell.h"
#import "YYModel/YYModel.h"
#import "emojiPanelModel.h"

static NSString *const indentifier_emojiCell = @"emojiCell";
static NSString *const indentifier_huohuaEmojiCell = @"huohuaEmojiCell";
static NSString *const indentifier_collectEmojiCell = @"collectEmojiCell";

@interface ViewController () <UICollectionViewDelegate, UICollectionViewDataSource>

// 装表情包的三个 cell 的 collectionview
@property(nonatomic, strong) UICollectionView * collectionView;
// uicollectionview 的 layout
@property(nonatomic, strong) UICollectionViewFlowLayout *layout;
// 装三个按钮的 view
@property(nonatomic, strong) UIView *emojiBtnView;
// 这个表情包面板里顶部的距离
@property(nonatomic, assign) NSInteger disFromTop;
// 装按钮的这个 view 的高度
@property(nonatomic, assign) NSInteger btnViewHeight;
// 决定着一共有几个表情包的种类
@property(nonatomic, assign) NSInteger numbersOf_emojiTypes;
// 数据 model 的属性
@property(nonatomic, strong) emojiPanelModel *emojiDataModel;

@end


@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
//    NSLog(@"viewDidLoad: self.view.bounds = %@", NSStringFromCGRect(self.view.bounds));
    
    self.numbersOf_emojiTypes = 3;
    
    [self setupLayout];
    [self setupCollectionView];
    [self setupEmojiBtnView];
    
    [self loadEmojiData];
    
//    NSLog(@"collectionView frame = %@", NSStringFromCGRect(self.collectionView.frame));
}

- (void)viewDidLayoutSubviews{
//    NSLog(@"viewDidLayoutSubviews: self.view.bounds = %@", NSStringFromCGRect(self.view.bounds));

}


// 只负责管理 cell 的排布方式。
- (void)setupLayout{
    
    self.disFromTop = 500;
    self.btnViewHeight = 70;
    
    // 1. layout
    self.layout = [[UICollectionViewFlowLayout alloc]init];
    self.layout.scrollDirection = UICollectionViewScrollDirectionHorizontal; // 水平
    //      大小
    self.layout.itemSize = CGSizeMake(self.view.bounds.size.width,
                                      self.view.bounds.size.height - self.disFromTop - self.btnViewHeight);
    // 得明写
    self.layout.minimumLineSpacing = 0;
    self.layout.minimumInteritemSpacing = 0;
//    //      这样写错误了自定义位置
//    self.layout.sectionInset = UIEdgeInsetsMake(self.disFromTop,
//                                                0,
//                                                self.btnViewHeight,
//                                                0);
//    self.layout.sectionInset = UIEdgeInsetsZero;
    
    /*
         layout.itemSize 👉 决定 cell 的大小。
         layout.sectionInset 👉 决定 cell 在 section 里的边距。
     */
}



// 自定义 cell 完成之后，要在这个 collectionview 中注册一下
// 还要设置分页的效果和滚动的
- (void)setupCollectionView{
    // 2. collectionview
    CGRect frame = CGRectMake(0, self.disFromTop,
                                        self.view.bounds.size.width,
                              self.view.bounds.size.height - self.disFromTop - self.btnViewHeight);
    
    // <这里> 我将 frame 改为现在的 CGRectZero
    self.collectionView = [[UICollectionView alloc] initWithFrame:frame collectionViewLayout:self.layout];
    
    self.collectionView.backgroundColor = [UIColor systemBackgroundColor];
    self.view.backgroundColor = [UIColor systemGrayColor];
    
    [self.view addSubview:self.collectionView];
    
    // 设置数据源和代理
    self.collectionView.dataSource = self;
    self.collectionView.delegate = self;
    
    //  注册 3 个 cell 类
    [self.collectionView registerClass:[emojiPanelCell class] forCellWithReuseIdentifier:indentifier_emojiCell];
    [self.collectionView registerClass:[huohuaEmojiPanelCell class] forCellWithReuseIdentifier:indentifier_huohuaEmojiCell];
    [self.collectionView registerClass:[collectEmojiPanelCell class] forCellWithReuseIdentifier:indentifier_collectEmojiCell];
    
    // 启动 collectionView 的分页效果
    self.collectionView.pagingEnabled = YES;
    
}



- (void)setupEmojiBtnView{
    // temp 用来设置高度的，先在这不管
//    CGFloat bottom = self.view.safeAreaInsets.bottom;
    
    // 3. emojiBtnview
    self.emojiBtnView = [[UIView alloc]init];
    self.emojiBtnView.frame= CGRectMake(0,
                                        self.disFromTop + self.collectionView.frame.size.height,
                                        self.view.bounds.size.width,
                                        self.btnViewHeight);
    self.emojiBtnView.backgroundColor = [UIColor systemBlueColor];
    [self.view addSubview:self.emojiBtnView];
//    NSLog(@"emojiView size = %@", NSStringFromCGRect(self.emojiBtnView.bounds));
}




- (void)loadEmojiData{
    // 1. 路径，找到文件
    NSString *path = [[NSBundle mainBundle] pathForResource:@"emojis" ofType:@"json"];
    NSData *data = [NSData dataWithContentsOfFile:path];
    if(!data){
        NSLog(@"找不到 emojis.json 文件");
        return;
    }
    
    // 2. 转化为 字典
    NSError *error = nil;
    NSDictionary *emojiDict = [NSJSONSerialization JSONObjectWithData:data options:NSJSONReadingAllowFragments error:&error];
    if(error){
        NSLog(@"json 文件解析失败, %@", error);
        return;
    }
    
//    NSLog(@"字典：%@", emojiDict);
    
    // 3. 使用 yymodel 转化为 数据模型
    emojiPanelModel *model = [emojiPanelModel yy_modelWithJSON:emojiDict];
    
    // 4. 更新到属性
    self.emojiDataModel = model;
    
    // 验证
//    NSLog(@"systemsEmojis = %@", model.systemsEmojis);
//    NSLog(@"huohuaCustomEmojis = %@", model.huohuaCustomEmojis);
//    NSLog(@"collectEmojis = %@", model.collectEmojis);

    
    [self.collectionView reloadData];
}


#pragma mark - uicollectionviewDatasource

// 只有一个分组
- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    return 1;
}

// 
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
//    NSLog(@"numberOfItemsInSection = %ld", (long)self.numbersOf_emojiTypes);

    return self.numbersOf_emojiTypes;
}


/*
   1. 重用 定义 cell
 */
- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    
    // todo: 根据数据源，调用不同的 panelcell 的数据设置函数，将数据传入
    //       panelcell 会根据这个数据，配置不同的表情包面板
    
    if(indexPath.item == 0){
        NSLog(@"indexPath.item == 0");
        emojiPanelCell *emojiCell = [self.collectionView dequeueReusableCellWithReuseIdentifier:indentifier_emojiCell forIndexPath:indexPath];
        // 传入参数
        [emojiCell configWithEmojis:self.emojiDataModel.systemsEmojis];
        
        return emojiCell;
        
    }
    else if(indexPath.item == 1){
        NSLog(@"indexPath.item == 1");
        huohuaEmojiPanelCell *huohuaCell = [self.collectionView dequeueReusableCellWithReuseIdentifier:indentifier_huohuaEmojiCell forIndexPath:indexPath];
        [huohuaCell configWithEmojis:self.emojiDataModel.huohuaCustomEmojis];
        
        return huohuaCell;
    }
    else if (indexPath.item == 2){
        NSLog(@"indexPath.item == 2");
        collectEmojiPanelCell *collectCell = [self.collectionView dequeueReusableCellWithReuseIdentifier:indentifier_collectEmojiCell forIndexPath:indexPath];
        [collectCell configWithEmojis:self.emojiDataModel.collectEmojis];
        
        return collectCell;
        
    }
    
    NSLog(@"indexPath.item == 00");
    
    return nil;
}

@end
