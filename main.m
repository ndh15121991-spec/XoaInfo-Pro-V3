#import <UIKit/UIKit.h>
@interface Controller : UITableViewController
@property NSMutableDictionary *profile;
@end
@implementation Controller
-(NSString*)path:(NSString*)name {return [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory,NSUserDomainMask,YES).firstObject stringByAppendingPathComponent:name];}
-(void)viewDidLoad { [super viewDidLoad]; self.title=@"XoaInfo Pro 3.0"; self.profile=[[NSDictionary dictionaryWithContentsOfFile:[self path:@"profile.plist"]] mutableCopy] ?: [@{@"Model":@"iPhone 15 Pro Max",@"iOS":@"18.0",@"Tên":@"Test iPhone",@"Locale":@"vi_VN"} mutableCopy]; }
-(NSInteger)numberOfSectionsInTableView:(UITableView*)t{return 2;}
-(NSInteger)tableView:(UITableView*)t numberOfRowsInSection:(NSInteger)s{return s?3:4;}
-(NSString*)tableView:(UITableView*)t titleForHeaderInSection:(NSInteger)s{return s?@"Dữ liệu nội bộ":@"Hồ sơ mô phỏng (chỉ trong app)";}
-(NSArray*)keys{return @[@"Model",@"iOS",@"Tên",@"Locale"];}
-(UITableViewCell*)tableView:(UITableView*)t cellForRowAtIndexPath:(NSIndexPath*)p {UITableViewCell*c=[[UITableViewCell alloc]initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:nil]; if(!p.section){NSString*k=[self keys][p.row];c.textLabel.text=k;c.detailTextLabel.text=self.profile[k];}else c.textLabel.text=@[@"Lưu RRS nội bộ",@"Restore nhanh",@"Reset hồ sơ"][p.row];c.accessoryType=UITableViewCellAccessoryDisclosureIndicator;return c;}
-(void)save { [self.profile writeToFile:[self path:@"profile.plist"] atomically:YES];[self.tableView reloadData];}
-(void)message:(NSString*)s {UIAlertController*a=[UIAlertController alertControllerWithTitle:@"XoaInfo" message:s preferredStyle:UIAlertControllerStyleAlert];[a addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];[self presentViewController:a animated:YES completion:nil];}
-(void)tableView:(UITableView*)t didSelectRowAtIndexPath:(NSIndexPath*)p {[t deselectRowAtIndexPath:p animated:YES];if(!p.section){NSString*k=[self keys][p.row];UIAlertController*a=[UIAlertController alertControllerWithTitle:k message:@"Giá trị kiểm thử nội bộ" preferredStyle:UIAlertControllerStyleAlert];[a addTextFieldWithConfigurationHandler:^(UITextField*f){f.text=self.profile[k];}];[a addAction:[UIAlertAction actionWithTitle:@"Hủy" style:UIAlertActionStyleCancel handler:nil]];[a addAction:[UIAlertAction actionWithTitle:@"Lưu" style:UIAlertActionStyleDefault handler:^(UIAlertAction*x){self.profile[k]=a.textFields.firstObject.text ?: @"";[self save];}]];[self presentViewController:a animated:YES completion:nil];}else if(p.row==0){BOOL ok=[self.profile writeToFile:[self path:@"rrs.plist"] atomically:YES];[self message:ok?@"Đã lưu":@"Lỗi lưu"];}else if(p.row==1){NSDictionary*d=[NSDictionary dictionaryWithContentsOfFile:[self path:@"rrs.plist"]];if(d){self.profile=[d mutableCopy];[self save];}else [self message:@"Chưa có bản sao"];}else{UIAlertController*a=[UIAlertController alertControllerWithTitle:@"Reset hồ sơ?" message:@"Chỉ xóa hồ sơ nội bộ." preferredStyle:UIAlertControllerStyleAlert];[a addAction:[UIAlertAction actionWithTitle:@"Hủy" style:UIAlertActionStyleCancel handler:nil]];[a addAction:[UIAlertAction actionWithTitle:@"Reset" style:UIAlertActionStyleDestructive handler:^(UIAlertAction*x){[self.profile removeAllObjects];[self save];}]];[self presentViewController:a animated:YES completion:nil];}}
@end
@interface AppDelegate : UIResponder <UIApplicationDelegate>
@property (nullable, nonatomic, strong) UIWindow *window;
@end
@implementation AppDelegate
-(BOOL)application:(UIApplication*)a didFinishLaunchingWithOptions:(NSDictionary*)o {self.window=[[UIWindow alloc]initWithFrame:UIScreen.mainScreen.bounds];self.window.rootViewController=[[UINavigationController alloc]initWithRootViewController:[[Controller alloc]initWithStyle:UITableViewStyleInsetGrouped]];[self.window makeKeyAndVisible];return YES;}
@end
int main(int argc,char**argv){@autoreleasepool{return UIApplicationMain(argc,argv,nil,NSStringFromClass(AppDelegate.class));}}
