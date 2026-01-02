//
//  UIApplication.h
//  CRToast
//
//  Created by Nizamet Özkan on 2.01.2026.
//


#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIApplication (ActiveWindow)

@property (nonatomic, readonly, nullable) UIWindow *hb_activeWindow
    NS_EXTENSION_UNAVAILABLE_IOS("Not available in app extensions.");

@end

NS_ASSUME_NONNULL_END
