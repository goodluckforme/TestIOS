//
//  JoystickView.m
//  Test
//
//  Created by maqi on 2026/6/22.
//

#import "JoystickView.h"

/// 摇杆头最大移动半径（相对视图宽高的比例）
static const CGFloat kKnobMoveRatio = 0.35;

@interface JoystickView ()

/// 摇杆头当前位置（相对于视图中心）
@property (nonatomic, assign) CGPoint knobOffset;

/// 摇杆头视图
@property (nonatomic, strong) UIView *knobView;

/// 当前是否正在被触摸操作中
@property (nonatomic, assign, getter=isTracking) BOOL tracking;

/// 当前 x 轴偏移量
@property (nonatomic, assign, readwrite) CGFloat currentX;

/// 当前 y 轴偏移量
@property (nonatomic, assign, readwrite) CGFloat currentY;

@end

@implementation JoystickView

#pragma mark - Initialization

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self commonInit];
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
        [self commonInit];
    }
    return self;
}

- (void)commonInit {
    self.trackColor = [UIColor colorWithWhite:0.9 alpha:0.3];
    self.knobColor = [UIColor colorWithWhite:0.4 alpha:0.8];
    self.knobOffset = CGPointZero;
    self.currentX = 0;
    self.currentY = 0;
    self.backgroundColor = [UIColor clearColor];

    [self setupKnob];
}

/// 配置摇杆头（内圈）
- (void)setupKnob {
    self.knobView = [[UIView alloc] init];
    self.knobView.backgroundColor = self.knobColor;
    self.knobView.userInteractionEnabled = NO;
    [self addSubview:self.knobView];
}

#pragma mark - Layout

- (void)layoutSubviews {
    [super layoutSubviews];

    CGFloat diameter = self.bounds.size.width;
    CGFloat knobSize = diameter * 0.4;

    // 摇杆头默认在中心
    self.knobView.frame = CGRectMake(0, 0, knobSize, knobSize);
    self.knobView.center = CGPointMake(
        self.bounds.size.width / 2 + self.knobOffset.x,
        self.bounds.size.height / 2 + self.knobOffset.y
    );
    self.knobView.layer.cornerRadius = knobSize / 2;
}

#pragma mark - Drawing

- (void)drawRect:(CGRect)rect {
    [super drawRect:rect];

    CGFloat diameter = MIN(rect.size.width, rect.size.height);
    CGFloat radius = diameter / 2;
    CGFloat ringWidth = 4.0;
    CGFloat outerRadius = radius - ringWidth / 2;
    CGPoint center = CGPointMake(rect.size.width / 2, rect.size.height / 2);

    CGContextRef ctx = UIGraphicsGetCurrentContext();

    // 外圈轨道 — 半透明圆环
    CGContextSetLineWidth(ctx, ringWidth);
    [self.trackColor setStroke];
    CGContextAddArc(ctx, center.x, center.y, outerRadius, 0, M_PI * 2, 0);
    CGContextStrokePath(ctx);

    // 画十字辅助线（弱显示，帮助用户感知中轴位置）
    CGFloat crossLen = radius * 0.6;
    [[self.trackColor colorWithAlphaComponent:0.2] setStroke];
    CGContextSetLineWidth(ctx, 1.0);
    // 水平线
    CGContextMoveToPoint(ctx, center.x - crossLen, center.y);
    CGContextAddLineToPoint(ctx, center.x + crossLen, center.y);
    CGContextStrokePath(ctx);
    // 垂直线
    CGContextMoveToPoint(ctx, center.x, center.y - crossLen);
    CGContextAddLineToPoint(ctx, center.x, center.y + crossLen);
    CGContextStrokePath(ctx);
}

#pragma mark - Touch Handling

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    UITouch *touch = [touches anyObject];
    CGPoint location = [touch locationInView:self];
    CGFloat radius = self.bounds.size.width / 2;

    // 触摸点超出 1.3 倍半径则忽略
    CGFloat dist = sqrt(pow(location.x - self.bounds.size.width / 2, 2) +
                        pow(location.y - self.bounds.size.height / 2, 2));
    if (dist > radius * 1.3) return;

    self.tracking = YES;
    [self updateWithTouch:touch];
}

- (void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    if (!self.tracking) return;
    [self updateWithTouch:[touches anyObject]];
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    self.tracking = NO;
    [self returnToCenter];
}

- (void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    self.tracking = NO;
    [self returnToCenter];
}

#pragma mark - Touch Logic

/// 根据触摸位置更新摇杆偏移
- (void)updateWithTouch:(UITouch *)touch {
    CGPoint location = [touch locationInView:self];
    CGPoint center = CGPointMake(self.bounds.size.width / 2,
                                 self.bounds.size.height / 2);
    CGFloat maxRadius = self.bounds.size.width * kKnobMoveRatio;

    // 计算偏移向量
    CGFloat dx = location.x - center.x;
    CGFloat dy = location.y - center.y;
    CGFloat distance = sqrt(dx * dx + dy * dy);

    // 限制最大半径（让摇杆头不超出外圈）
    if (distance > maxRadius) {
        dx = dx / distance * maxRadius;
        dy = dy / distance * maxRadius;
        distance = maxRadius;
    }

    self.knobOffset = CGPointMake(dx, dy);
    self.currentX = dx / maxRadius;
    self.currentY = dy / maxRadius;

    // 更新摇杆头位置
    [self updateKnobPosition];

    // 计算方向并回调
    JoystickDirection direction = [self directionFromX:self.currentX y:self.currentY];
    [self notifyDelegateWithDirection:direction];
}

/// 更新摇杆头 UI 位置
- (void)updateKnobPosition {
    CGPoint center = CGPointMake(self.bounds.size.width / 2,
                                 self.bounds.size.height / 2);
    self.knobView.center = CGPointMake(
        center.x + self.knobOffset.x,
        center.y + self.knobOffset.y
    );
}

/// 触摸结束，弹簧回中
- (void)returnToCenter {
    self.knobOffset = CGPointZero;
    self.currentX = 0;
    self.currentY = 0;

    [UIView animateWithDuration:0.25
                          delay:0
         usingSpringWithDamping:0.6
          initialSpringVelocity:0.8
                        options:UIViewAnimationOptionCurveEaseOut
                     animations:^{
        [self updateKnobPosition];
    } completion:nil];

    if ([self.delegate respondsToSelector:@selector(joystickDidReturnToCenter:)]) {
        [self.delegate joystickDidReturnToCenter:self];
    }
}

/// 根据 x/y 计算方向枚举
- (JoystickDirection)directionFromX:(CGFloat)x y:(CGFloat)y {
    // 死区：偏移量小于 0.15 视为归中
    CGFloat deadZone = 0.15;
    if (fabs(x) < deadZone && fabs(y) < deadZone) {
        return JoystickDirectionCenter;
    }

    BOOL isUp = y < -deadZone;
    BOOL isDown = y > deadZone;
    BOOL isLeft = x < -deadZone;
    BOOL isRight = x > deadZone;

    if (isUp && isLeft)     return JoystickDirectionUpLeft;
    if (isUp && isRight)    return JoystickDirectionUpRight;
    if (isDown && isLeft)   return JoystickDirectionDownLeft;
    if (isDown && isRight)  return JoystickDirectionDownRight;
    if (isUp)               return JoystickDirectionUp;
    if (isDown)             return JoystickDirectionDown;
    if (isLeft)             return JoystickDirectionLeft;
    if (isRight)            return JoystickDirectionRight;

    return JoystickDirectionCenter;
}

/// 通知代理并打印日志
- (void)notifyDelegateWithDirection:(JoystickDirection)direction {
    NSString *dirStr = [self stringFromDirection:direction];

    // 打印 x y 数据
    NSLog(@"[摇杆] x=%.2f, y=%.2f, 方向=%@",
          self.currentX, self.currentY, dirStr);

    if ([self.delegate respondsToSelector:@selector(joystickView:didUpdateX:y:direction:)]) {
        [self.delegate joystickView:self
                          didUpdateX:self.currentX
                                   y:self.currentY
                           direction:direction];
    }
}

/// 方向枚举转中文描述
- (NSString *)stringFromDirection:(JoystickDirection)direction {
    switch (direction) {
        case JoystickDirectionCenter:     return @"归中";
        case JoystickDirectionUp:         return @"上 ⬆️";
        case JoystickDirectionDown:       return @"下 ⬇️";
        case JoystickDirectionLeft:       return @"左 ⬅️";
        case JoystickDirectionRight:      return @"右 ➡️";
        case JoystickDirectionUpLeft:     return @"左上 ↖️";
        case JoystickDirectionUpRight:    return @"右上 ↗️";
        case JoystickDirectionDownLeft:   return @"左下 ↙️";
        case JoystickDirectionDownRight:  return @"右下 ↘️";
    }
}

@end
