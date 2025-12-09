# LingoBreeze 🐸

A beautiful Flutter language learning app with smooth animations and an engaging user experience. This project demonstrates modern Flutter development practices, including custom animations, page transitions, and responsive UI design.

## 📱 Features

### Two Main Screens
1. **Language Selection Screen**
   - Interactive grid of 9 languages (Hindi, English, Marathi, Tamil, Urdu, Telugu, Kannada, Malayalam)
   - Animated mascot character in a floating boat
   - Speech bubble with entrance animation
   - Responsive language selection chips with press feedback

2. **Onboarding Carousel**
   - Three onboarding pages: FOCUS!, PREPARE!, and JOURNEY!
   - Smooth page transitions with swipe gestures
   - Animated characters for each page
   - Dynamic page indicators
   - Animated wave effect on the final page


## 🎨 Animations Implemented

### 1. **Entrance Animations**
- **Staggered Grid Animation**: Language chips appear with a cascading effect using `ScaleTransition` and `FadeTransition`
- **Speech Bubble Pop**: Elastic entrance animation using `Curves.elasticOut`
- **Mascot Bounce**: Continuous floating animation with `AnimationController`

### 2. **Micro-Interactions**
- **Button Press Feedback**: Scale down animation on tap using `GestureDetector` and `ScaleTransition`
- **Language Chip Selection**: Smooth color and border transitions with `AnimatedContainer`
- **Mascot Wave**: Periodic rotation animation for the mascot's hand wave

### 3. **Page Transitions**
- **Slide and Fade**: Combined `SlideTransition` and `FadeTransition` for screen navigation
- **Carousel Swipe**: Smooth page transitions using `PageController` with cubic easing
- **Scale Transition**: Bounce effect when entering new screens

### 4. **Complex Animations**
- **Floating Boat**: Vertical translation animation with sine-wave motion
- **Wave Effect**: Custom painted wave at the bottom using `CustomPainter` with continuous animation
- **Character Entrance**: Scale animation with elastic bounce for onboarding characters
- **Page Indicators**: Animated width changes for active page indication

### 5. **Animation Controllers Used**
- `SingleTickerProviderStateMixin` for single animations
- `TickerProviderStateMixin` for multiple animation controllers
- `AnimationController` with various durations (300ms - 3000ms)
- `CurvedAnimation` with curves: `easeInOut`, `elasticOut`, `easeOutBack`, `easeOutCubic`

## 🏗️ Project Structure

```
lib/
├── main.dart                          # App entry point and configuration
├── screens/
│   ├── language_selection_screen.dart # First screen with language grid
│   ├── onboarding_screen.dart        # Carousel with 3 onboarding pages
│   └── home_screen.dart              # Final welcome screen
├── widgets/
│   ├── animated_button.dart          # Reusable button with press animation
│   ├── language_chip.dart            # Animated language selection chip
│   ├── animated_mascot.dart          # Floating and waving mascot widget
│   └── onboarding_page_widget.dart   # Individual onboarding page component
└── utils/
    ├── colors.dart                   # App color constants
    ├── constants.dart                # App constants (languages, durations)
    └── onboarding_data.dart          # Onboarding page data model
```

## 🚀 How to Run

### Prerequisites
- Flutter SDK (3.9.2 or higher)
- Dart SDK (3.9.2 or higher)
- Android Studio / Xcode / VS Code with Flutter extensions

### Installation Steps

1. **Navigate to project directory**
   ```bash
   cd "/home/akshat/Documents/Flutter apps/lingobreeze"
   ```

2. **Get dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

4. **For specific platforms**
   ```bash
   # Android
   flutter run -d android
   
   # iOS (macOS only)
   flutter run -d ios
   
   # Web
   flutter run -d chrome
   
   # Desktop
   flutter run -d macos    # macOS
   flutter run -d windows  # Windows
   flutter run -d linux    # Linux
   ```

## 🎯 Key Flutter Concepts Demonstrated

### 1. **Animation Controllers**
- Proper initialization and disposal of animation controllers
- Use of `vsync` with `TickerProviderStateMixin`
- Repeating and reversing animations

### 2. **Custom Painters**
- `CustomPainter` for drawing custom wave shapes
- Real-time animation with `shouldRepaint`

### 3. **State Management**
- Stateful widgets for interactive UI
- Proper state updates with `setState`
- Lifecycle management (`initState`, `dispose`)

### 4. **Navigation**
- `PageRouteBuilder` for custom page transitions
- `Navigator.pushReplacement` for one-way navigation
- Smooth transition duration control

### 5. **Responsive Design**
- `MediaQuery` for screen size adaptation
- Flexible layouts with `Expanded` and `Spacer`
- Responsive grid with `GridView`

### 6. **Widget Composition**
- Reusable widget components
- Proper separation of concerns
- Clean code organization

## 📐 Design Principles

- **Dark Theme**: Navy blue background with teal and green accents
- **Smooth Animations**: All animations use appropriate curves and durations
- **User Feedback**: Visual feedback for all interactions
- **Consistent Spacing**: Proper padding and margins throughout
- **Typography**: Clear hierarchy with different font sizes and weights

## 🔧 Customization

### Change Animation Speed
Edit duration values in `lib/utils/constants.dart`:
```dart
static const Duration shortDuration = Duration(milliseconds: 300);
static const Duration mediumDuration = Duration(milliseconds: 500);
static const Duration longDuration = Duration(milliseconds: 800);
```

### Modify Colors
Update color constants in `lib/utils/colors.dart`:
```dart
static const Color primaryDark = Color(0xFF0A1628);
static const Color teal = Color(0xFF00BFA5);
static const Color green = Color(0xFF7ED321);
```

### Add/Remove Languages
Edit the language list in `lib/utils/constants.dart`:
```dart
static const List<String> languages = [
  'हिन्दी', 'English', 'मराठी', // Add your languages here
];
```

## 🐛 Troubleshooting

### Build Errors
```bash
flutter clean
flutter pub get
flutter run
```

### Performance Issues
- Enable profile mode: `flutter run --profile`
- Check for unnecessary rebuilds
- Use `const` constructors where possible

## 📚 Additional Notes

### Animations Performance
- All animations use hardware acceleration
- Proper disposal prevents memory leaks
- Staggered animations create polished feel

### Code Quality
- Follows Flutter best practices
- Proper use of `const` constructors
- Meaningful variable and function names
- Clean separation of UI and logic

### Future Enhancements
- Add more languages
- Implement actual language learning content
- Add sound effects
- Persist language selection
- Add settings screen
- Implement analytics

## 📄 License

This project is created for educational purposes.

## 👨‍💻 Development

Built with ❤️ using Flutter

---

**Note**: This app is a demonstration of Flutter animations and UI design principles. The animations are carefully crafted to provide a smooth and engaging user experience while maintaining good performance across devices.
