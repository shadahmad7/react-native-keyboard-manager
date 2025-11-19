// ReactNativeKeyboardManager.mm

#import <IQKeyboardManager/IQKeyboardManager.h>

#ifdef RCT_NEW_ARCH_ENABLED
#import "RNKeyboardManagerSpec.h"

// New Architecture
@interface ReactNativeKeyboardManager : NSObject <NativeReactNativeKeyboardManagerSpec>
@end

@implementation ReactNativeKeyboardManager

- (void)enable {
    dispatch_async(dispatch_get_main_queue(), ^{
        [[IQKeyboardManager sharedManager] setEnable:YES];
    });
}

- (void)disable {
    dispatch_async(dispatch_get_main_queue(), ^{
        [[IQKeyboardManager sharedManager] setEnable:NO];
    });
}

@end

#else

#import <React/RCTBridgeModule.h>

// Old Architecture (Bridge)
@interface ReactNativeKeyboardManager : NSObject <RCTBridgeModule>
@end

@implementation ReactNativeKeyboardManager

RCT_EXPORT_MODULE(ReactNativeKeyboardManager);

RCT_EXPORT_METHOD(enable) {
    dispatch_async(dispatch_get_main_queue(), ^{
        [[IQKeyboardManager sharedManager] setEnable:YES];
    });
}

RCT_EXPORT_METHOD(disable) {
    dispatch_async(dispatch_get_main_queue(), ^{
        [[IQKeyboardManager sharedManager] setEnable:NO];
    });
}

@end

#endif
