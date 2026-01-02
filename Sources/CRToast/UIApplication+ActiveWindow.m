//
//  UIApplication.m
//  CRToast
//
//  Created by Nizamet Özkan on 2.01.2026.
//


#import "UIApplication+ActiveWindow.h"

@implementation UIApplication (ActiveWindow)

- (UIWindow * _Nullable)hb_activeWindow {
  if (@available(iOS 13.0, *)) {
    NSMutableArray<UIWindow *> *allWindows = [NSMutableArray array];
    
    for (UIScene *scene in self.connectedScenes) {
      UISceneActivationState state = scene.activationState;
      if (state != UISceneActivationStateForegroundActive &&
          state != UISceneActivationStateForegroundInactive) {
        continue;
      }
      
      if (![scene isKindOfClass:[UIWindowScene class]]) { continue; }
      
      UIWindowScene *windowScene = (UIWindowScene *)scene;
      [allWindows addObjectsFromArray:windowScene.windows];
    }
    
    for (UIWindow *w in allWindows) {
      if (w.isKeyWindow) { return w; }
    }
    
    return allWindows.firstObject;
  }
  
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
  return self.keyWindow ?: self.windows.firstObject;
#pragma clang diagnostic pop
}

@end
