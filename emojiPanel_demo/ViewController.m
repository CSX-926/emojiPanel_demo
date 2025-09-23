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
#import "MessageModel.h"
#import "MessageCell.h"

static NSString *const indentifier_emojiCell = @"emojiCell";
static NSString *const indentifier_huohuaEmojiCell = @"huohuaEmojiCell";
static NSString *const indentifier_collectEmojiCell = @"collectEmojiCell";
static NSString *const indentifier_messageCell = @"messageCell";

@interface ViewController () <UICollectionViewDelegate, UICollectionViewDataSource, UITableViewDelegate, UITableViewDataSource, UITextFieldDelegate, emojiPanelCellDelegate, huohuaEmojiPanelCellDelegate, collectEmojiPanelCellDelegate>

@property(nonatomic, strong) UITableView *messageView;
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
// 消息数据源数组，存储所有发送的消息
@property(nonatomic, strong) NSMutableArray<MessageModel *> *messageArray;
// 当前输入模式：0=无面板, 1=表情包面板, 2=系统输入面板
@property(nonatomic, assign) NSInteger currentInputMode;

// textInputBarView的约束引用
@property(nonatomic, strong) NSLayoutConstraint *textInputBarBottomConstraint;
@property(nonatomic, strong) NSLayoutConstraint *textInputBarTopConstraint;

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
    [self setupMessageView];
    
    [self loadEmojiData];
    
    // 初始化消息数组
    self.messageArray = [[NSMutableArray alloc] init];
    
    // 初始状态：不显示任何面板
    self.currentInputMode = 0; // 初始模式：无面板
    
//    NSLog(@"collectionView frame = %@", NSStringFromCGRect(self.collectionView.frame));
}

- (void)viewDidLayoutSubviews{
//    NSLog(@"viewDidLayoutSubviews: self.view.bounds = %@", NSStringFromCGRect(self.view.bounds));

}


// layout 对象里面 只负责管理 cell 的排布方式。
- (void)setupLayout{
    
    self.disFromTop = 530;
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
    
    self.collectionView = [[UICollectionView alloc] initWithFrame:frame collectionViewLayout:self.layout];
    
    self.collectionView.backgroundColor = [UIColor systemBackgroundColor];
    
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
    
    // 初始时隐藏表情面板，刚进入页面时不显示任何面板
    self.collectionView.hidden = YES;
    self.emojiBtnView.hidden = YES;
}



- (void)setupEmojiBtnView{
    
    // 1. emojiBtnview
    self.emojiBtnView = [[UIView alloc]init];
    self.emojiBtnView.backgroundColor = [UIColor systemBackgroundColor];
    [self.view addSubview:self.emojiBtnView];
//    NSLog(@"emojiView size = %@", NSStringFromCGRect(self.emojiBtnView.bounds));
    
    self.emojiBtnView.translatesAutoresizingMaskIntoConstraints = NO;
    [NSLayoutConstraint activateConstraints:@[
        [self.emojiBtnView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.emojiBtnView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.emojiBtnView.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
        [self.emojiBtnView.heightAnchor constraintEqualToConstant:self.btnViewHeight]
    ]];
    
    
    // 2. 三个 btn 的相关设置
    self.systemEmojiBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [self.systemEmojiBtn setTitle:@"系统" forState:UIControlStateNormal];
    [self.systemEmojiBtn setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [self.emojiBtnView addSubview:self.systemEmojiBtn];
    self.systemEmojiBtn.translatesAutoresizingMaskIntoConstraints = NO;
    
    
    self.huohuaEmojiBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [self.huohuaEmojiBtn setTitle:@"💥" forState:UIControlStateNormal];
    [self.huohuaEmojiBtn setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [self.emojiBtnView addSubview:self.huohuaEmojiBtn];
    self.huohuaEmojiBtn.translatesAutoresizingMaskIntoConstraints = NO;
    
    
    self.collectEmojiBtn = [UIButton buttonWithType:UIButtonTypeCustom];
     [self.collectEmojiBtn setTitle:@"收藏" forState:UIControlStateNormal];
     [self.collectEmojiBtn setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
     [self.emojiBtnView addSubview:self.collectEmojiBtn];
     self.collectEmojiBtn.translatesAutoresizingMaskIntoConstraints = NO;
    
    
    // 按钮添加事件
    [self.systemEmojiBtn addTarget:self action:@selector(systemEmojiBtnTapped) forControlEvents:UIControlEventTouchUpInside];
    [self.huohuaEmojiBtn addTarget:self action:@selector(huohuaEmojiBtnTapped) forControlEvents:UIControlEventTouchUpInside];
    [self.collectEmojiBtn addTarget:self action:@selector(collectEmojiBtnTapped) forControlEvents:UIControlEventTouchUpInside];
    
    
    
    // 4. 删除按钮
    self.deleteBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [self.deleteBtn setTitle:@"删除" forState:UIControlStateNormal];
    [self.deleteBtn setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [self.emojiBtnView addSubview:self.deleteBtn];
    self.deleteBtn.translatesAutoresizingMaskIntoConstraints = NO;
    
    
    
    CGFloat btnWidthHeight = 60;
    CGFloat disFromLeft = 20;
    
    // auto layout 
    [NSLayoutConstraint activateConstraints:@[
        [self.systemEmojiBtn.leadingAnchor constraintEqualToAnchor:self.emojiBtnView.leadingAnchor constant:disFromLeft],
        [self.systemEmojiBtn.widthAnchor constraintEqualToConstant:btnWidthHeight],
        [self.systemEmojiBtn.heightAnchor constraintEqualToConstant:btnWidthHeight],
        [self.systemEmojiBtn.centerYAnchor constraintEqualToAnchor:self.emojiBtnView.centerYAnchor],
        
        [self.huohuaEmojiBtn.leadingAnchor constraintEqualToAnchor:self.systemEmojiBtn.trailingAnchor constant:0],
        [self.huohuaEmojiBtn.widthAnchor constraintEqualToConstant:btnWidthHeight],
        [self.huohuaEmojiBtn.heightAnchor constraintEqualToConstant:btnWidthHeight],
        [self.huohuaEmojiBtn.centerYAnchor constraintEqualToAnchor:self.emojiBtnView.centerYAnchor],
        
        [self.collectEmojiBtn.leadingAnchor constraintEqualToAnchor:self.huohuaEmojiBtn.trailingAnchor constant:0],
        [self.collectEmojiBtn.widthAnchor constraintEqualToConstant:btnWidthHeight],
        [self.collectEmojiBtn.heightAnchor constraintEqualToConstant:btnWidthHeight],
        [self.collectEmojiBtn.centerYAnchor constraintEqualToAnchor:self.emojiBtnView.centerYAnchor],
        
        [self.deleteBtn.trailingAnchor constraintEqualToAnchor:self.emojiBtnView.trailingAnchor constant:-10],
        [self.deleteBtn.widthAnchor constraintEqualToConstant:btnWidthHeight],
        [self.deleteBtn.heightAnchor constraintEqualToConstant:btnWidthHeight],
        [self.deleteBtn.centerYAnchor constraintEqualToAnchor:self.emojiBtnView.centerYAnchor]
    ]];
    
    
    
    // 手势
//    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc]init];
//    [self.deleteBtn addGestureRecognizer:tap];
    // 直接整个
    [self.deleteBtn addTarget:self action:@selector(deleteEmojiFromTextField) forControlEvents:UIControlEventTouchUpInside];
    
    // todo : 弄个长按一直删除的功能
    
    
}


- (void)setupTextInputBar{
    // 0. 上面这层 view - 位置在emojiBtnView上方
    self.textInputBarView = [[UIView alloc]init];
    self.textInputBarView.backgroundColor = [UIColor colorWithRed:0.9 green:0.9 blue:0.9 alpha:1.0];
    [self.view addSubview:self.textInputBarView];
    
    
     self.textInputBarView.translatesAutoresizingMaskIntoConstraints = NO;
     
     // 保存约束引用
     self.textInputBarBottomConstraint = [self.textInputBarView.bottomAnchor constraintEqualToAnchor:self.emojiBtnView.topAnchor];
     
     [NSLayoutConstraint activateConstraints:@[
         [self.textInputBarView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
         [self.textInputBarView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
         self.textInputBarBottomConstraint,
         [self.textInputBarView.heightAnchor constraintEqualToConstant:50]
//         [self.textInputBarView.topAnchor constraintEqualToAnchor:self.messageView.bottomAnchor]
     ]];
    
    
    // 1. 输入框
    self.textField = [[UITextField alloc]init];
    self.textField.placeholder = @"请输入";
    self.textField.borderStyle = UITextBorderStyleRoundedRect;
    self.textField.delegate = self;
    [self.textInputBarView addSubview:self.textField];
    self.textField.translatesAutoresizingMaskIntoConstraints = NO;
    [self.textField addTarget:self action:@selector(textFieldTapped) forControlEvents:UIControlEventTouchDown];
    
    // 2. 发送按钮
    self.pushBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [self.pushBtn setTitle:@"发送" forState:UIControlStateNormal];
    [self.pushBtn setTitle:@"已发送" forState:UIControlStateHighlighted];
    [self.pushBtn setBackgroundColor:[UIColor colorWithRed:0.7 green:0.7 blue:0.7 alpha:1.0]];
    self.pushBtn.layer.cornerRadius = 6;
    self.pushBtn.layer.borderColor = [UIColor systemGrayColor].CGColor;
    [self.textInputBarView addSubview:self.pushBtn];
    self.pushBtn.translatesAutoresizingMaskIntoConstraints = NO;
    [self.pushBtn addTarget:self action:@selector(sendMessage) forControlEvents:UIControlEventTouchUpInside];
    
    
    // 3. 切换按钮
    self.changeBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [self.changeBtn setTitle:@"表情包" forState:UIControlStateNormal];
    [self.changeBtn setTitle:@"信息" forState:UIControlStateHighlighted];
    [self.changeBtn setBackgroundColor:[UIColor colorWithRed:0.7 green:0.7 blue:0.7 alpha:1.0]];
    self.changeBtn.layer.cornerRadius = 6;
    [self.textInputBarView addSubview:self.changeBtn];
    self.changeBtn.translatesAutoresizingMaskIntoConstraints = NO;
    [self.changeBtn addTarget:self action:@selector(changeBtnTapped) forControlEvents:UIControlEventTouchUpInside];

    
    [NSLayoutConstraint activateConstraints:@[
        [self.changeBtn.leadingAnchor constraintEqualToAnchor:self.textInputBarView.leadingAnchor constant:8],
        [self.changeBtn.centerYAnchor constraintEqualToAnchor:self.textInputBarView.centerYAnchor],
        [self.changeBtn.widthAnchor constraintEqualToConstant:70],
        [self.changeBtn.heightAnchor constraintEqualToConstant:40],
        
        [self.pushBtn.trailingAnchor constraintEqualToAnchor:self.textInputBarView.trailingAnchor constant:-8],
        [self.pushBtn.centerYAnchor constraintEqualToAnchor:self.textInputBarView.centerYAnchor],
        [self.pushBtn.widthAnchor constraintEqualToConstant:70],
        [self.pushBtn.heightAnchor constraintEqualToConstant:40],
        
        
        [self.textField.leadingAnchor constraintEqualToAnchor:self.changeBtn.trailingAnchor constant:6],
        [self.textField.trailingAnchor constraintEqualToAnchor:self.pushBtn.leadingAnchor constant:-6],
        [self.textField.heightAnchor constraintEqualToConstant:40],
        [self.textField.centerYAnchor constraintEqualToAnchor:self.textInputBarView.centerYAnchor]
    ]];
}




- (void)setupMessageView {
    // 创建消息面板的UITableView，位置在输入框上方
    // 高度为 disFromTop - 50，留出输入框的空间
    self.messageView = [[UITableView alloc] initWithFrame:CGRectZero 
                                                    style:UITableViewStylePlain];
    // CGRectMake(0, 0, self.view.bounds.size.width, self.disFromTop - 50) 
    

    self.messageView.backgroundColor = [UIColor systemBackgroundColor];
    self.messageView.dataSource = self;
    self.messageView.delegate = self;
    

    [self.messageView registerClass:[MessageCell class] forCellReuseIdentifier:indentifier_messageCell];
    
    // 设置 cell 的显示属性, 显示分割线
    self.messageView.separatorStyle = UITableViewCellSeparatorStyleSingleLine;
    self.messageView.rowHeight = UITableViewAutomaticDimension; // 自动计算行高
    self.messageView.estimatedRowHeight = 60; 
    

    [self.view addSubview:self.messageView];
    
    self.messageView.translatesAutoresizingMaskIntoConstraints = NO;
    [NSLayoutConstraint activateConstraints:@[
        [self.messageView.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor],
        [self.messageView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:8],
        [self.messageView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-8],
        [self.messageView.bottomAnchor constraintEqualToAnchor:self.textInputBarView.topAnchor constant:-6]
    ]];
    
    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(messageViewTapped)];
    [self.messageView addGestureRecognizer:tap];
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



#pragma mark - textfield 的 相关的函数

/*
     [textField becomeFirstResponder];
     [textField resignFirstResponder];
 */


// 输入框被点击，默认显示消息面板
- (void)textFieldTapped{
    if(self.currentInputMode == 0){
        [self showSystemPanel];

        [self moveInputBarToTop];
    }
}



- (void)changeBtnTapped{
    // 1 表情包
    if(self.currentInputMode == 1){
        [self showSystemPanel];
    }else{
        [self showEmojiPanel];
    }
}




// 显示表情键盘
- (void)showEmojiPanel{
    // 隐藏系统键盘
    [self.textField resignFirstResponder];
    
    // 将输入框移动到顶部，形成正确的布局
    [self moveInputBarToTop];
    

    self.collectionView.hidden = NO;
    self.emojiBtnView.hidden = NO;
    self.collectionView.alpha = 0;
    self.emojiBtnView.alpha = 0;
    [UIView animateWithDuration:0.3 animations:^{
        self.collectionView.alpha = 1;
        self.emojiBtnView.alpha = 1;
    }];
    

    [self.changeBtn setTitle:@"文字" forState:UIControlStateNormal];
    self.currentInputMode = 1; 
}


// 显示系统键盘
- (void)showSystemPanel{
    [self.textField becomeFirstResponder];
    [self hideEmojiPanel];
    
    [self.changeBtn setTitle:@"表情包" forState:UIControlStateNormal];
    self.currentInputMode = 2; // 系统输入面板状态
}




// 隐藏表情面板
- (void)hideEmojiPanel {

    [UIView animateWithDuration:0.3 animations:^{
            self.collectionView.alpha = 0;
            self.emojiBtnView.alpha = 0;
        } completion:^(BOOL finished){
            self.collectionView.hidden = YES;
            self.emojiBtnView.hidden = YES;
        }];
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
        // 1. 设置代理
        emojiCell.delegate = self;
        // 2. 传入参数
        [emojiCell configWithEmojis:self.emojiDataModel.systemsEmojis];
        
        return emojiCell;
        
    }
    else if(indexPath.item == 1){
        NSLog(@"indexPath.item == 1");
        huohuaEmojiPanelCell *huohuaCell = [self.collectionView dequeueReusableCellWithReuseIdentifier:indentifier_huohuaEmojiCell forIndexPath:indexPath];
        huohuaCell.delegate = self;
        [huohuaCell configWithEmojis:self.emojiDataModel.huohuaCustomEmojis];
        
        return huohuaCell;
    }
    else if (indexPath.item == 2){
        NSLog(@"indexPath.item == 2");
        collectEmojiPanelCell *collectCell = [self.collectionView dequeueReusableCellWithReuseIdentifier:indentifier_collectEmojiCell forIndexPath:indexPath];
        collectCell.delegate = self;
        [collectCell configWithEmojis:self.emojiDataModel.collectEmojis];
        
        return collectCell;
        
    }
    
    NSLog(@"indexPath.item == 00");
    
    return nil;
}





#pragma mark - UITableView DataSource

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.messageArray.count;
}


// 
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    MessageCell *cell = [tableView dequeueReusableCellWithIdentifier:indentifier_messageCell forIndexPath:indexPath];
    MessageModel *message = self.messageArray[indexPath.row];
    
    [cell configureWithMessage:message];
    return cell;
}


#pragma mark - messageView 点击
- (void) messageViewTapped{
    [self hideAllPanels];
}



#pragma mark - 实现 emojiPanelCell 协议
- (void)emojiPanelCell:(id)cell didSelectEmoji:(emojiItem *)emoji{
    self.textField.text = [self.textField.text stringByAppendingString:emoji.value];
    NSLog(@"用户点击系统表情 %@", emoji.value);
}

- (void)huohuaEmojiPanelCell:(id)cell didSelectEmoji:(emojiItem *)emoji{
    
    NSLog(@"用户点击火花表情 %@", emoji.value);
    
    // huohua 自动发送表情消息
    [self sendEmojiMessage:emoji.value];
}

- (void)collectEmojiPanelCell:(id)cell didSelectEmoji:(emojiItem *)emoji{
    NSLog(@"用户点击收藏表情 %@", emoji.value);
    
    // 收藏自动发送表情消息
    [self sendEmojiMessage:emoji.value];
}





#pragma mark - 按钮的函数

// 删除按钮点击时，执行的真正逻辑
- (void) deleteEmojiFromTextField {
    
//    NSLog(@"deleteButton : deleteEmojiFromTextField  ");
    if(self.textField.text.length == 0){
        return;
    }
    
    NSRange range = [self.textField.text rangeOfComposedCharacterSequenceAtIndex:self.textField.text.length - 1];
    self.textField.text = [self.textField.text substringToIndex:range.location];
    
// 这个有问题
//    if (self.textField.text.length > 0) {
//        self.textField.text = [self.textField.text substringToIndex:self.textField.text.length - 1];
//    }
    
/*
        rangeOfComposedCharacterSequenceAtIndex 它能帮你识别「用户看到的最后一个字符」的范围。
 */
}





- (void)sendMessage {
    NSString *textMessage = self.textField.text;
    
    if (textMessage.length == 0) {
        NSLog(@"textMessage is empty");
        return;
    }
    
    
    MessageModel *message = [[MessageModel alloc] init];
    message.type = messageTextType; 
    message.messageText = textMessage;
    
    // 存
    [self.messageArray addObject:message];
    
    // 刷新，触发数据源方法，更新到 messageview 上
    [self.messageView reloadData];
    
    // 清空
    self.textField.text = @"";
    
//    NSLog(@"消息已发送: %@", textMessage);
}




- (void)sendEmojiMessage:(NSString *)emojiText {
    MessageModel *message = [[MessageModel alloc] init];
    message.type = messageEmojiType;
    message.messageText = emojiText;
    
    // emojiText 就是image 的名字
    UIImage *image = [UIImage imageNamed:emojiText];
    message.image = image;
    
    [self.messageArray addObject:message]; // 添加，也是发送
    [self.messageView reloadData];
    
    

    self.textField.text = @"";
//    NSLog(@"表情已发送: %@", emojiText);
}




// messageview - textinputview - emojibtnview
- (void)moveInputBarToTop {
    self.textInputBarBottomConstraint.constant = - (self.view.bounds.size.height - self.disFromTop - self.btnViewHeight);
    
    
    [UIView animateWithDuration:0.3 animations:^{
        [self.view layoutIfNeeded];
    }];
    
}


- (void)moveInputBarToBottom {
    
    // 设置为 0 就是原来的位置
    self.textInputBarBottomConstraint.constant = 0;
    [UIView animateWithDuration:0.3 animations:^{
        [self.view layoutIfNeeded];
    }];
}




// 点击空白的时候 隐藏所有面板
- (void)hideAllPanels {
    [self.textField resignFirstResponder];


//    if(self.currentInputMode == 1){
//        [self hideEmojiPanel];
//    }
//    else if (self.currentInputMode == 2){
//        [self.textField resignFirstResponder];
//    }
    
    // 将输入框移回底部
    [self moveInputBarToBottom];
    
    // 更新按钮标题
    [self.changeBtn setTitle:@"表情包" forState:UIControlStateNormal];
    self.currentInputMode = 0; // 重置为无面板状态
}

@end
