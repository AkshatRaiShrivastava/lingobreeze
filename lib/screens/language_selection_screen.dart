import 'package:flutter/material.dart';
import 'package:lingobreeze/screens/home_screen.dart';
import 'package:lingobreeze/utils/colors.dart';
import 'package:lingobreeze/utils/constants.dart';
import 'package:lingobreeze/widgets/animated_button.dart';
import 'package:lingobreeze/widgets/language_chip.dart';
// import 'package:lingobreeze/widgets/animated_mascot.dart';
// import 'package:lingobreeze/screens/onboarding_screen.dart';

/// Language selection screen - first screen of the app
class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen>
    with TickerProviderStateMixin {
  String? selectedLanguage;
  late AnimationController _boatController;
  late AnimationController _bubbleController;
  late AnimationController _frogEntranceController;
  late Animation<double> _boatAnimation;
  late Animation<double> _bubbleScaleAnimation;
  late Animation<double> _bubbleFadeAnimation;
  late Animation<Offset> _frogSlideAnimation;

  @override
  void initState() {
    super.initState();

    // Frog entrance animation (slide from left)
    _frogEntranceController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _frogSlideAnimation = Tween<Offset>(
      begin: const Offset(-1.5, 0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _frogEntranceController,
        curve: Curves.easeOutCubic,
      ),
    );

    // Boat floating animation
    _boatController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );

    _boatAnimation = Tween<double>(begin: -5, end: 5).animate(
      CurvedAnimation(parent: _boatController, curve: Curves.easeInOut),
    );

    // Speech bubble animation
    _bubbleController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _bubbleScaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _bubbleController,
        curve: Curves.elasticOut,
      ),
    );

    _bubbleFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _bubbleController,
        curve: Curves.easeIn,
      ),
    );

    // Start animations
    _frogEntranceController.forward().then((_) {
      // Start boat floating after entrance
      _boatController.repeat(reverse: true);
    });
    
    // Start bubble animation after delay
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        _bubbleController.forward();
      }
    });
  }

  @override
  void dispose() {
    _boatController.dispose();
    _bubbleController.dispose();
    _frogEntranceController.dispose();
    super.dispose();
  }

  void _navigateToOnboarding() {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const HomeScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;

          var tween = Tween(begin: begin, end: end).chain(
            CurveTween(curve: curve),
          );

          var offsetAnimation = animation.drive(tween);
          var fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeIn),
          );

          return SlideTransition(
            position: offsetAnimation,
            child: FadeTransition(
              opacity: fadeAnimation,
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '12:30',
                    style: TextStyle(
                      color: AppColors.textWhite,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.signal_cellular_4_bar,
                        color: AppColors.textWhite,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.wifi,
                        color: AppColors.textWhite,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.battery_full,
                        color: AppColors.textWhite,
                        size: 20,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Language Grid
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 2.2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: AppConstants.languages.length,
                  itemBuilder: (context, index) {
                    final language = AppConstants.languages[index];
                    return LanguageChip(
                      language: language,
                      isSelected: selectedLanguage == language,
                      onTap: () {
                        setState(() {
                          selectedLanguage = language;
                        });
                      },
                      index: index,
                    );
                  },
                ),
              ),
            ),

            // Speech Bubble
            AnimatedBuilder(
              animation: _bubbleController,
              builder: (context, child) {
                return FadeTransition(
                  opacity: _bubbleFadeAnimation,
                  child: ScaleTransition(
                    scale: _bubbleScaleAnimation,
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 32),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 20,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.lightGrey,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Text(
                        'Choose your language to begin your journey!',
                        style: TextStyle(
                          color: AppColors.primaryDark,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                );
              },
            ),

            // Small triangle for speech bubble
            AnimatedBuilder(
              animation: _bubbleController,
              builder: (context, child) {
                return FadeTransition(
                  opacity: _bubbleFadeAnimation,
                  child: CustomPaint(
                    size: const Size(20, 10),
                    painter: TrianglePainter(),
                  ),
                );
              },
            ),

            const SizedBox(height: 8),

            // Mascot in boat
            Expanded(
              flex: 2,
              child: Stack(
                children: [
                  // Boat with mascot - animated entrance from left
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: SlideTransition(
                      position: _frogSlideAnimation,
                      child: AnimatedBuilder(
                        animation: _boatAnimation,
                        builder: (context, child) {
                          return Transform.translate(
                            offset: Offset(0, _boatAnimation.value),
                            child: Center(
                              child: Image.asset(
                                'assets/frog_boat.png',
                                height: 200,
                                fit: BoxFit.contain,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Continue Button
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: AnimatedButton(
                text: 'Continue',
                onPressed: selectedLanguage != null
                    ? _navigateToOnboarding
                    : () {},
                backgroundColor: AppColors.teal,
                width: double.infinity,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.lightGrey
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(size.width / 2, size.height)
      ..lineTo(0, 0)
      ..lineTo(size.width, 0)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
