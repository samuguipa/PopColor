#import <UIKit/UIKit.h>

// Pop pregunta al globo por "overrideBadgeBackgroundColor" y, si no hay respuesta, usa rojo.
// Este tweak responde con el color que dotto++ está mostrando en ese globo.

@interface SBIconBadgeView : UIView
@end

static id ask(id object, NSString *name) {
    SEL sel = NSSelectorFromString(name);
    return [object respondsToSelector:sel] ? [object valueForKey:name] : nil;
}

%hook SBIconBadgeView
%new
- (UIColor *)overrideBadgeBackgroundColor {
    // 1) El color que se ve ahora mismo en el punto de dotto++
    UIView *overlay = ask(self, @"dottoPlusPlusBadgeOverlay");
    UIImageView *image = ask(overlay, @"imageView");
    if (overlay && !overlay.hidden && image) return image.tintColor;
    // 2) Si no, se le pide a dotto++ que lo calcule (nil = Pop usa rojo)
    return ask(self, @"dottoPlusPlusBadgeColour");
}
%end
