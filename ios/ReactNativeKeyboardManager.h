// ReactNativeKeyboardManager.h

#ifdef RCT_NEW_ARCH_ENABLED
#import "RNKeyboardManagerSpec.h"
@interface ReactNativeKeyboardManager : NSObject <NativeReactNativeKeyboardManagerSpec>
#else
#import <React/RCTBridgeModule.h>
@interface ReactNativeKeyboardManager : NSObject <RCTBridgeModule>
#endif
@end
