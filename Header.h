#import <YouTubeHeader/YTSettingsGroupData.h>
#import <YouTubeHeader/YTSettingsPickerViewController.h>
#import <YouTubeHeader/YTSettingsSectionItem.h>
#import <YouTubeHeader/YTSettingsSectionItemManager.h>
#import <YouTubeHeader/YTSettingsViewController.h>
#import <YouTubeHeader/YTToastResponderEvent.h>
#import <YouTubeHeader/YTIIcon.h>
#import <roothide.h>

#define TweakName @"FLEXHelperForYT"

#define EnablesTweakKey @"FHYTActivateTweak"
#define ShakeKey @"FHYTShakeToActivate"

@interface YTSettingsSectionItemManager (FLEXHelperForYT)
- (void)updateFLEXHelperForYTSectionWithEntry:(id)entry;
@end

@interface FLEXManager : NSObject
@property (nonatomic, readonly, class) FLEXManager *sharedManager;
- (void)showExplorer;
@end