//
//  ColorClockView.m
//  ColorClock
//
//  Created by Martin Lonnemann on 1/8/26.
//

#import "ColorClockView.h"

@implementation ColorClockView

- (instancetype)initWithFrame:(NSRect)frame isPreview:(BOOL)isPreview
{
    self = [super initWithFrame:frame isPreview:isPreview];
    if (self) {
        [self setAnimationTimeInterval:1.0/30.0];
    }
    return self;
}

- (void)startAnimation
{
    [super startAnimation];
}

- (void)stopAnimation
{
    [super stopAnimation];
}

- (void)drawRect:(NSRect)rect
{
    [super drawRect:rect];
    
    // Get current time
    NSDate *now = [NSDate date];
    NSCalendar *calendar = [NSCalendar currentCalendar];
    NSDateComponents *components = [calendar components:(NSCalendarUnitHour | NSCalendarUnitMinute | NSCalendarUnitSecond) fromDate:now];
    
    NSInteger hour = [components hour];
    NSInteger minute = [components minute];
    NSInteger second = [components second];
    
    // Construct hex string
    NSString *hexString = [NSString stringWithFormat:@"#%02ld%02ld%02ld", (long)hour, (long)minute, (long)second];
    
    // Calculate color components
    // Interpret decimal digits as hex digits (e.g. 12 -> 0x12)
    CGFloat red = ((hour / 10) * 16 + (hour % 10)) / 255.0;
    CGFloat green = ((minute / 10) * 16 + (minute % 10)) / 255.0;
    CGFloat blue = ((second / 10) * 16 + (second % 10)) / 255.0;
    
    NSColor *backgroundColor = [NSColor colorWithCalibratedRed:red green:green blue:blue alpha:1.0];
    
    // Draw background
    [backgroundColor setFill];
    NSRectFill(rect);
    
    // Calculate dynamic font size
    CGFloat fontSize = rect.size.height * 0.15;
    if (fontSize < 20.0) { fontSize = 20.0; } // Minimum size
    
    // Draw text
    NSDictionary *attributes = @{
        NSFontAttributeName: [NSFont monospacedDigitSystemFontOfSize:fontSize weight:NSFontWeightBold],
        NSForegroundColorAttributeName: [NSColor whiteColor]
    };
    
    NSAttributedString *attributedString = [[NSAttributedString alloc] initWithString:hexString attributes:attributes];
    NSSize textSize = [attributedString size];
    NSPoint textOrigin = NSMakePoint(NSMidX(rect) - textSize.width / 2.0, NSMidY(rect) - textSize.height / 2.0);
    
    [attributedString drawAtPoint:textOrigin];
}

- (void)animateOneFrame
{
    [self setNeedsDisplay:YES];
    return;
}

- (BOOL)hasConfigureSheet
{
    return NO;
}

- (NSWindow*)configureSheet
{
    return nil;
}

- (BOOL)isOpaque
{
    return YES;
}

@end
