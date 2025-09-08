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

@interface ViewController () <UICollectionViewDelegate, UICollectionViewDataSource, UITextFieldDelegate>

// 装表情包的三个 cell 的 collectionview
@property(nonatomic, strong) UICollectionView * collectionView;
// uicollectionview 的 layout
@property(nonatomic, strong) UICollectionViewFlowLayout *layout;
// 装三个按钮的 view
@property(nonatomic, strong) UIView *emojiBtnView;
// 系统表情
@property(nonatomic, strong) UIButton *systemEmojiBtn;
// 火花表情
@property(nonatomic, strong) UIButton *huohuaEmojiBtn;
// 收藏表情
@property(nonatomic, strong) UIButton *collectEmojiBtn;
// 删除的 btn
@property(nonatomic, strong) UIButton *deleteBtn;
// 这个表情包面板里顶部的距离
@property(nonatomic, assign) NSInteger disFromTop;
// 装按钮的这个 view 的高度
@property(nonatomic, assign) NSInteger btnViewHeight;
// 决定着一共有几个表情包的种类
@property(nonatomic, assign) NSInteger numbersOf_emojiTypes;
// 数据 model 的属性
@property(nonatomic, strong) emojiPanelModel *emojiDataModel;
// 上面输入的 view
@property(nonatomic, strong) UIView *textInputBarView;
// 输入框
@property(nonatomic, strong) UITextField *textField;
// 发送的按钮
@property(nonatomic, strong) UIButton *pushBtn;
// 切换按钮
@property(nonatomic, strong) UIButton *changeBtn;

@end


@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
//    NSLog(@"viewDidLoad: self.view.bounds = %@", NSStringFromCGRect(self.view.bounds));
    
    self.numbersOf_emojiTypes = 3;
    
    [self setupLayout];
    [self setupCollectionView];
    [self setupEmojiBtnView];
    [self setupTextInputBar];
    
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
    
    // 1. emojiBtnview
    self.emojiBtnView = [[UIView alloc]init];
    self.emojiBtnView.frame = CGRectMake(0,
                                        self.disFromTop + self.collectionView.frame.size.height,
                                        self.view.bounds.size.width,
                                        self.btnViewHeight);
    self.emojiBtnView.backgroundColor = [UIColor systemBackgroundColor];
    [self.view addSubview:self.emojiBtnView];
//    NSLog(@"emojiView size = %@", NSStringFromCGRect(self.emojiBtnView.bounds));
    
    // 2. btn 
    CGFloat btnWidthHeight = 60;
    CGFloat disFromLeft = 10;
    
    self.systemEmojiBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    // 位置相对父视图
    self.systemEmojiBtn.frame = CGRectMake(disFromLeft,
                                           0,
                                           btnWidthHeight,
                                           btnWidthHeight);
    [self.systemEmojiBtn setTitle:@"系统" forState:UIControlStateNormal];
//    self.systemEmojiBtn setBackgroundImage: forState: ];
    [self.systemEmojiBtn setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [self.emojiBtnView addSubview:self.systemEmojiBtn];
    
    
    self.huohuaEmojiBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    self.huohuaEmojiBtn.frame = CGRectMake(disFromLeft + btnWidthHeight,
                                           0,
                                           btnWidthHeight,
                                           btnWidthHeight);
    [self.huohuaEmojiBtn setTitle:@"💥" forState:UIControlStateNormal];
    [self.huohuaEmojiBtn setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [self.emojiBtnView addSubview:self.huohuaEmojiBtn];
    
    
    self.collectEmojiBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    self.collectEmojiBtn.frame = CGRectMake(disFromLeft + btnWidthHeight * 2,
                                           0,
                                           btnWidthHeight,
                                           btnWidthHeight);
    [self.collectEmojiBtn setTitle:@"收藏" forState:UIControlStateNormal];
    [self.collectEmojiBtn setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [self.emojiBtnView addSubview:self.collectEmojiBtn];
    
    
    // 事件
    [self.systemEmojiBtn addTarget:self action:@selector(systemEmojiBtnTapped) forControlEvents:UIControlEventTouchUpInside];
    [self.huohuaEmojiBtn addTarget:self action:@selector(huohuaEmojiBtnTapped) forControlEvents:UIControlEventTouchUpInside];
    [self.collectEmojiBtn addTarget:self action:@selector(collectEmojiBtnTapped) forControlEvents:UIControlEventTouchUpInside];
    
    
    
    self.deleteBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    self.deleteBtn.frame = CGRectMake(self.emojiBtnView.frame.size.width - btnWidthHeight - 10,
                                           0,
                                           btnWidthHeight,
                                           btnWidthHeight);
    [self.deleteBtn setTitle:@"删除" forState:UIControlStateNormal];
    [self.deleteBtn setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [self.emojiBtnView addSubview:self.deleteBtn];
    
    
    
}


- (void)setupTextInputBar{
    self.textInputBarView = [[UIView alloc]init];
    self.textInputBarView.frame = CGRectMake(0, self.disFromTop - 50, self.view.bounds.size.width,  50);
    self.textInputBarView.backgroundColor = [UIColor systemBackgroundColor];
    
    [self.view addSubview:self.textInputBarView];
    
    // 1. 输入框
    self.textField = [[UITextField alloc]init];
    self.textField.frame = CGRectMake(8,
                                      5,
                                      self.textInputBarView.frame.size.width - 150,
                                      40);
//    self.textField.center = self.textInputBarView.center;
//    self.textField.backgroundColor = [UIColor systemRedColor];
    self.textField.placeholder = @"请输入";
    self.textField.borderStyle = UITextBorderStyleRoundedRect;
    self.textField.delegate = self;
    [self.textInputBarView addSubview:self.textField];
    
    // 2. 发送按钮
    self.pushBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    self.pushBtn.frame = CGRectMake(self.textInputBarView.frame.size.width - 80,
                                    5,
                                    70,
                                    40);
    
    [self.pushBtn setTitle:@"发送" forState:UIControlStateNormal];
    [self.pushBtn setTitle:@"已发送" forState:UIControlStateHighlighted];
    [self.pushBtn setBackgroundColor:[UIColor systemGrayColor]];
    
    self.pushBtn.layer.cornerRadius = 6;
    self.pushBtn.layer.borderWidth = 1;
    self.pushBtn.layer.borderColor = [UIColor systemGrayColor].CGColor;

    [self.textInputBarView addSubview:self.pushBtn];
    
    
    // 3. 切换按钮
    self.changeBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    self.changeBtn.frame = CGRectMake(self.textField.frame.size.width + 14,
                                    5,
                                    50,
                                    40);
    
    [self.changeBtn setTitle:@"切换" forState:UIControlStateNormal];
    [self.changeBtn setBackgroundColor:[UIColor systemGrayColor]];

    [self.textInputBarView addSubview:self.changeBtn];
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



#pragma mark - textfield 的
- (BOOL)textFieldShouldBeginEditing:(UITextField *)textField{
    return NO;
}



#pragma mark - 面板的切换函数
- (void)systemEmojiBtnTapped {
    NSIndexPath *indexPath = [NSIndexPath indexPathForItem:0 inSection:0];
    [self.collectionView scrollToItemAtIndexPath:indexPath
                                atScrollPosition:UICollectionViewScrollPositionCenteredHorizontally
                                        animated:YES];
}

- (void)huohuaEmojiBtnTapped {
    NSIndexPath *indexPath = [NSIndexPath indexPathForItem:1 inSection:0];
    [self.collectionView scrollToItemAtIndexPath:indexPath
                                atScrollPosition:UICollectionViewScrollPositionCenteredHorizontally
                                        animated:YES];
}

- (void)collectEmojiBtnTapped {
    NSIndexPath *indexPath = [NSIndexPath indexPathForItem:2 inSection:0];
    [self.collectionView scrollToItemAtIndexPath:indexPath
                                atScrollPosition:UICollectionViewScrollPositionCenteredHorizontally
                                        animated:YES];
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


// 重用 定义 cell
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
