# LingoBreeze - App Flow & Animation Details

## 📱 Screen Flow

```

Onboarding Screen (Page 1: FOCUS!)
         ↓ (Swipe/Tap)
Onboarding Screen (Page 2: PREPARE!)
         ↓ (Swipe/Tap)
Onboarding Screen (Page 3: JOURNEY!)
         ↓ (Fade + Scale Transition)
Language Selection Screen
```

## 🎬 Animation Breakdown by Screen

### Screen 1: Language Selection

#### Elements & Animations:

1. **Status Bar (Top)**
   - Static display: Time, signal icons, battery
   - No animation

2. **Language Grid (9 chips in 3x3)**
   - **Staggered Entrance**: Each chip appears with delay (50ms * index)
   - **Animation Type**: Scale (0 → 1) + Fade (0 → 1)
   - **Duration**: 400ms + stagger delay
   - **Curve**: `Curves.elasticOut` for bounce effect
   
3. **Chip Interaction**
   - **Tap Response**: Color change + border highlight
   - **Duration**: 200ms
   - **Curve**: `Curves.easeInOut`
   - **Selected State**: Teal color + thicker border

4. **Speech Bubble**
   - **Entrance**: Scale + Fade animation
   - **Duration**: 600ms
   - **Delay**: 800ms after screen load
   - **Curve**: `Curves.elasticOut`
   - **Triangle pointer**: Custom painted, same animation

5. **Mascot (Frog) 🐸**
   - **Bounce Animation**: Continuous vertical movement
   - **Duration**: 2000ms, repeating
   - **Range**: ±10px vertical
   - **Curve**: `Curves.easeInOut`
   - **Wave Animation**: Periodic rotation (hand wave)
   - **Wave Duration**: 500ms
   - **Wave Frequency**: Every 2 seconds

6. **Boat**
   - **Float Animation**: Synchronized with mascot bounce
   - **Duration**: 3000ms, repeating
   - **Range**: ±5px vertical
   - **Shadow**: Animated with boat position

7. **Continue Button**
   - **Press Animation**: Scale down (1.0 → 0.95)
   - **Duration**: 100ms
   - **State Change**: Grey (disabled) → Teal (enabled)
   - **Glow Effect**: Shadow with button color opacity

#### Screen Transition Out:
- **Type**: Slide + Fade
- **Direction**: Right to Left
- **Duration**: 600ms
- **Curve**: `Curves.easeInOutCubic`

---

### Screen 2: Onboarding Carousel

#### Page 1: "FOCUS! Your Mind!"

**Elements:**
1. **Title "FOCUS!"**
   - Scale animation (0.8 → 1.0)
   - Duration: 800ms
   - Curve: `Curves.easeOutBack`

2. **Character (Monk) 🧘**
   - Scale animation with elastic bounce
   - Duration: 1200ms
   - Curve: `Curves.elasticOut`
   - Glow effect: Radial gradient + shadow

3. **Description Text**
   - Slide from bottom + Fade
   - Duration: 800ms
   - Offset: (0, 0.3) → (0, 0)

4. **Arrow Button**
   - Scale pulse when page changes
   - Duration: 300ms
   - Background: Dark circle

**Page Indicators:**
- Active: Width 24px, Teal color
- Inactive: Width 8px, Grey color
- Transition: 300ms smooth

---

#### Page 2: "PREPARE! For the Quest!"

**Elements:**
1. **Title "PREPARE!"**
   - Same animation pattern as Page 1
   - Independent animation controller

2. **Character (Pirate) 🏴‍☠️**
   - Elastic scale entrance
   - Brown/rust color glow

3. **Arrow Button**
   - Still dark background
   - Rotates on hover (web)

---

#### Page 3: "JOURNEY! Awaits!"

**Elements:**
1. **Title "JOURNEY!"**
   - Final page animation

2. **Character (Frog) 🐸**
   - Mascot returns with green glow
   - Name: "LingoBreeze"

3. **Wave Effect (Bottom)**
   - **Custom Painter**: Sine wave shape
   - **Animation**: Continuous horizontal movement
   - **Duration**: 2000ms, repeating
   - **Color**: Bright green (#7ED321)
   - **Height**: ~200px
   - **Wave Function**: `sin((x / width * 2π) + (t * 2π))`

4. **Arrow Button**
   - Changes to **white background**
   - Dark arrow icon
   - Indicates final action

#### Page Transition:
- **Type**: PageView with PageController
- **Swipe**: Left/Right gesture enabled
- **Tap**: Arrow button advances page
- **Curve**: `Curves.easeInOutCubic`
- **Duration**: 600ms

---

## 🎨 Animation Techniques Used

### 1. AnimationController
```dart
_controller = AnimationController(
  duration: const Duration(milliseconds: 800),
  vsync: this,
);
```

### 2. Tween Animations
```dart
_scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
  CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
);
```

### 3. Staggered Animations
```dart
Future.delayed(Duration(milliseconds: index * 50), () {
  _controller.forward();
});
```

### 4. Custom Transitions
```dart
PageRouteBuilder(
  transitionsBuilder: (context, animation, secondaryAnimation, child) {
    return SlideTransition(
      position: offsetAnimation,
      child: FadeTransition(opacity: fadeAnimation, child: child),
    );
  },
);
```

### 5. Custom Painting
```dart
CustomPainter for wave shape with real-time animation
```

---

## ⚡ Performance Optimizations

1. **Proper Disposal**: All controllers disposed in `dispose()` method
2. **Const Constructors**: Used where possible to reduce rebuilds
3. **Efficient Animations**: Hardware-accelerated transformations
4. **Staggered Loading**: Prevents UI jank on initial load
5. **Isolated Animations**: Each widget manages its own animations

---

## 🎯 Key Flutter Patterns

- **StatefulWidget** for animated components
- **TickerProviderStateMixin** for multiple animations
- **AnimatedBuilder** for efficient repaints
- **TweenAnimationBuilder** for one-time animations
- **GestureDetector** for tap/press feedback
- **PageController** for carousel functionality

---

## 📊 Animation Timing Summary

| Element | Duration | Curve | Type |
|---------|----------|-------|------|
| Language Chips | 400ms | elasticOut | Scale + Fade |
| Speech Bubble | 600ms | elasticOut | Scale + Fade |
| Mascot Bounce | 2000ms | easeInOut | Translation (loop) |
| Wave Animation | 500ms | easeInOut | Rotation (periodic) |
| Button Press | 100ms | easeInOut | Scale |
| Page Transition | 600ms | easeInOutCubic | Slide + Fade |
| Onboarding Entry | 800ms | easeOutBack | Scale + Slide |
| Character Entry | 1200ms | elasticOut | Scale |
| Final Transition | 800ms | easeOutCubic | Fade + Scale |

---

This detailed breakdown showcases the comprehensive animation system implemented in LingoBreeze, demonstrating advanced Flutter animation techniques and best practices.
