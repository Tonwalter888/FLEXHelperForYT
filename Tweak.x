#import "Header.h"

extern BOOL EnablesTweak();
extern BOOL Shake();

%hook YTAppDelegate
- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    if (EnablesTweak()) [[%c(FLEXManager) sharedManager] showExplorer];
    return %orig;
}
- (void)application:(UIApplication *)application didFinishLaunchingWithOptionsImplementation:(NSDictionary *)implementation {
    %orig;
    if (EnablesTweak()) [[%c(FLEXManager) sharedManager] showExplorer];
}
- (void)sceneDidBecomeActive:(UIScene *)scene {
    %orig;
    if (EnablesTweak()) [[%c(FLEXManager) sharedManager] showExplorer];
}
%end

%hook UIWindow
- (void)motionBegan:(UIEventSubtype)motion withEvent:(UIEvent *)event {
    %orig;
    if (motion == UIEventSubtypeMotionShake && Shake()) [[%c(FLEXManager) sharedManager] showExplorer];
}
%end