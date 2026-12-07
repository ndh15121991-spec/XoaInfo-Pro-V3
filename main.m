#import <UIKit/UIKit.h>
@interface Controller : UITableViewController
@property(nonatomic,strong) NSMutableDictionary *profile;
@property(nonatomic,strong) NSArray *catalog;
@end
@implementation Controller
-(NSString*)path:(NSString*)name {NSString *base=NSSearchPathForDirectoriesInDomains(NSApplicationSupportDirectory,NSUserDomainMask,YES).firstObject; if(!base) base=[NSHomeDirectory() stringByAppendingPathComponent:@"Library/Application Support"]; NSString *dir=[base stringByAppendingPathComponent:@"XoaInfoPro"]; NSError *error=nil; if(![[NSFileManager defaultManager] createDirectoryAtPath:dir withIntermediateDirectories:YES attributes:nil error:&error]) NSLog(@"XoaInfo storage: %@",error); return [dir stringByAppendingPathComponent:name];}
-(void)viewDidLoad {
 [super viewDidLoad]; self.title=@"XoaInfo Pro 4.0.1"; self.navigationController.navigationBar.prefersLargeTitles=YES;
 self.catalog=@[
@[@"iPhone 14",@"iPhone14,7",@"A15 Bionic",@"6 GB",@"6.1 inch",@"26.1"],
@[@"iPhone 14 Plus",@"iPhone14,8",@"A15 Bionic",@"6 GB",@"6.7 inch",@"26.1"],
@[@"iPhone 14 Pro",@"iPhone15,2",@"A16 Bionic",@"6 GB",@"6.1 inch",@"26.1"],
@[@"iPhone 14 Pro Max",@"iPhone15,3",@"A16 Bionic",@"6 GB",@"6.7 inch",@"26.1"],
@[@"iPhone 15",@"iPhone15,4",@"A16 Bionic",@"6 GB",@"6.1 inch",@"26.1"],
@[@"iPhone 15 Plus",@"iPhone15,5",@"A16 Bionic",@"6 GB",@"6.7 inch",@"26.1"],
@[@"iPhone 15 Pro",@"iPhone16,1",@"A17 Pro",@"8 GB",@"6.1 inch",@"26.1"],
@[@"iPhone 15 Pro Max",@"iPhone16,2",@"A17 Pro",@"8 GB",@"6.7 inch",@"26.1"],
@[@"iPhone 16",@"iPhone17,3",@"A18",@"8 GB",@"6.1 inch",@"26.1"],
@[@"iPhone 16 Plus",@"iPhone17,4",@"A18",@"8 GB",@"6.7 inch",@"26.1"],
@[@"iPhone 16 Pro",@"iPhone17,1",@"A18 Pro",@"8 GB",@"6.3 inch",@"26.1"],
@[@"iPhone 16 Pro Max",@"iPhone17,2",@"A18 Pro",@"8 GB",@"6.9 inch",@"26.1"]];
 self.profile=[[NSDictionary dictionaryWithContentsOfFile:[self path:@"profile.plist"]] mutableCopy];
 if(![self validProfile:self.profile]) [self apply:0];
 if([[NSUserDefaults standardUserDefaults] boolForKey:@"autoRandom"]) [self randomize];
 self.tableView.rowHeight=56;
}
-(BOOL)validProfile:(NSDictionary*)d { if(![d[@"iOS"] hasPrefix:@"26."]) return NO; for(NSArray*a in self.catalog) if([a[0] isEqual:d[@"Model"]]) return YES; return NO; }
-(void)save { [self.profile writeToFile:[self path:@"profile.plist"] atomically:YES]; [self.tableView reloadData]; }
-(void)apply:(NSUInteger)i { NSArray *a=self.catalog[i]; self.profile=[@{@"Model":a[0],@"Identifier":a[1],@"Chip":a[2],@"RAM":a[3],@"Màn hình":a[4],@"iOS":a[5]} mutableCopy]; [self save]; }
-(void)randomize { NSMutableArray *choices=[NSMutableArray array]; for(NSUInteger i=0;i<self.catalog.count;i++) if(![self.catalog[i][0] isEqual:self.profile[@"Model"]]) [choices addObject:@(i)]; if(choices.count){ [self.profile writeToFile:[self path:@"previous.plist"] atomically:YES]; [self apply:[choices[arc4random_uniform((uint32_t)choices.count)] unsignedIntegerValue]]; } }
-(NSArray*)keys{return @[@"Model",@"Identifier",@"Chip",@"RAM",@"Màn hình",@"iOS"];}
-(NSInteger)numberOfSectionsInTableView:(UITableView*)t{return 3;}
-(NSInteger)tableView:(UITableView*)t numberOfRowsInSection:(NSInteger)s{return s==0?3:s==1?6:4;}
-(NSString*)tableView:(UITableView*)t titleForHeaderInSection:(NSInteger)s{return @[@"Thao tác nhanh",@"Giới thiệu — thông số mô phỏng",@"Sao lưu và khôi phục"][s];}
-(NSString*)tableView:(UITableView*)t titleForFooterInSection:(NSInteger)s{return s==1?@"Chỉ hiển thị trong XoaInfo Pro. Không thay đổi phần cứng hoặc thông tin hệ thống iOS.":nil;}
-(void)toggle:(UISwitch*)sender {[[NSUserDefaults standardUserDefaults] setBool:sender.on forKey:@"autoRandom"];}
-(UITableViewCell*)tableView:(UITableView*)t cellForRowAtIndexPath:(NSIndexPath*)p {
 UITableViewCell*c=[[UITableViewCell alloc]initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:nil];
 if(p.section==1){NSString*k=[self keys][p.row];c.textLabel.text=k;c.detailTextLabel.text=self.profile[k];c.selectionStyle=UITableViewCellSelectionStyleNone;}
 else {NSArray *labels=p.section==0?@[@"Random ngay",@"Chọn model",@"Random khi mở app"]:@[@"Lưu RRS",@"Khôi phục RRS",@"Hồ sơ trước",@"Reset hồ sơ"];NSArray *icons=p.section==0?@[@"shuffle",@"iphone",@"bolt"]:@[@"square.and.arrow.down",@"clock.arrow.circlepath",@"arrow.uturn.backward",@"trash"];c.textLabel.text=labels[p.row];c.imageView.image=[UIImage systemImageNamed:icons[p.row]];c.imageView.tintColor=UIColor.systemBlueColor;c.accessoryType=UITableViewCellAccessoryDisclosureIndicator;if(p.section==0&&p.row==2){UISwitch *sw=[UISwitch new];sw.on=[[NSUserDefaults standardUserDefaults] boolForKey:@"autoRandom"];[sw addTarget:self action:@selector(toggle:) forControlEvents:UIControlEventValueChanged];c.accessoryView=sw;c.selectionStyle=UITableViewCellSelectionStyleNone;}}
 return c;
}
-(void)message:(NSString*)s {UIAlertController*a=[UIAlertController alertControllerWithTitle:@"XoaInfo" message:s preferredStyle:UIAlertControllerStyleAlert];[a addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];[self presentViewController:a animated:YES completion:nil];}
-(void)tableView:(UITableView*)t didSelectRowAtIndexPath:(NSIndexPath*)p {
 [t deselectRowAtIndexPath:p animated:YES];
 if(p.section==0){if(p.row==0){[self randomize];return;}if(p.row==1){UIAlertController*a=[UIAlertController alertControllerWithTitle:@"Chọn model mô phỏng" message:nil preferredStyle:UIAlertControllerStyleAlert];for(NSUInteger i=0;i<self.catalog.count;i++){[a addAction:[UIAlertAction actionWithTitle:self.catalog[i][0] style:UIAlertActionStyleDefault handler:^(UIAlertAction*x){[self.profile writeToFile:[self path:@"previous.plist"] atomically:YES];[self apply:i];}]];}[a addAction:[UIAlertAction actionWithTitle:@"Hủy" style:UIAlertActionStyleCancel handler:nil]];[self presentViewController:a animated:YES completion:nil];}return;}
 if(p.section!=2)return;
 if(p.row==0){[self message:[self.profile writeToFile:[self path:@"rrs.plist"] atomically:YES]?@"Đã lưu":@"Lỗi lưu"];return;}
 if(p.row==3){[self apply:0];return;}
 NSDictionary*d=[NSDictionary dictionaryWithContentsOfFile:[self path:p.row==1?@"rrs.plist":@"previous.plist"]];if([self validProfile:d]){self.profile=[d mutableCopy];[self save];}else [self message:@"Chưa có bản sao tương thích"];
}
@end
@interface AppDelegate : UIResponder <UIApplicationDelegate>
@property (nullable, nonatomic, strong) UIWindow *window;
@end
@implementation AppDelegate
-(BOOL)application:(UIApplication*)a didFinishLaunchingWithOptions:(NSDictionary*)o {self.window=[[UIWindow alloc]initWithFrame:UIScreen.mainScreen.bounds];self.window.rootViewController=[[UINavigationController alloc]initWithRootViewController:[[Controller alloc]initWithStyle:UITableViewStyleInsetGrouped]];[self.window makeKeyAndVisible];return YES;}
@end
int main(int argc,char**argv){@autoreleasepool{return UIApplicationMain(argc,argv,nil,NSStringFromClass(AppDelegate.class));}}
