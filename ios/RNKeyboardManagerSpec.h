// RNKeyboardManagerSpec.h

#import <React/RCTBridgeModule.h>
#import <React/RCTTurboModule.h>

@protocol NativeReactNativeKeyboardManagerSpec <RCTTurboModule>
- (void)enable;
- (void)disable;
@end
