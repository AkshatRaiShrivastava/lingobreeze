import 'dart:math' show pi, sin;
import 'package:flutter/material.dart';
import 'package:lingobreeze/screens/language_selection_screen.dart';
import 'package:lingobreeze/utils/colors.dart';
import 'package:lingobreeze/utils/onboarding_data.dart';
import 'package:lingobreeze/widgets/onboarding_page_widget.dart';
// import 'package:lingobreeze/screens/home_screen.dart';

/// Onboarding carousel screen with smooth page transitions
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  late PageController _pageController;
  int _currentPage = 0;
  late AnimationController _buttonController;
  late Animation<double> _buttonScaleAnimation;
  late AnimationController _waveController;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: 'AHOY!!',
      subtitle: 'Welcome aboard!',
      description:
          'Learn language as you sail\nthrough islands of\nadventure!',
    //   imagePath: 'assets/frog-pirate.png',
    imagePath: 'assets/frog_pirate.png',
      characterName: 'HOPPIE',
      buttonColor: const Color(0xFFFF8A65),
    ),
    OnboardingPage(
      title: 'FOCUS!',
      subtitle: 'Your Mind!',
      description:
          'Master words, unlock\ntreasures and level up your\njourney.',
      imagePath: 'assets/moksh_preist.png',
      characterName: 'MOKSH',
      buttonColor: const Color(0xFFFF8A65),
    ),
    OnboardingPage(
      title: 'PREPARE!',
      subtitle: 'For the Quest!',
      description:
          'Face tougher challenges,\nearn rare rewards & rise as a\ntrue language warrior.',
      imagePath: 'assets/moksh_pirate.png',
      characterName: 'MOKSH',
      buttonColor: const Color(0xFF8B5A3C),
    ),
    OnboardingPage(
      title: 'JOURNEY!',
      subtitle: 'Awaits!',
      description: '',
      imagePath: 'assets/frog_pirate.png',
      characterName: 'LingoBreeze',
      buttonColor: AppColors.green,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    // Button animation controller
    _buttonController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _buttonScaleAnimation = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _buttonController, curve: Curves.easeInOut),
    );

    _buttonController.forward();

    // Wave controller for green wave effect
    _waveController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _buttonController.dispose();
    _waveController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
    _buttonController.forward(from: 0);
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    } else {
      _navigateToHome();
    }
  }

  void _navigateToHome() {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const LanguageSelectionScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeIn),
          );

          var scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
          );

          return FadeTransition(
            opacity: fadeAnimation,
            child: ScaleTransition(
              scale: scaleAnimation,
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 800),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: Stack(
        children: [
          // Green wave at bottom (visible on last page)
          // if (_currentPage == _pages.length -2)
          //   Positioned(
          //     bottom: 0,
          //     left: 0,
          //     right: 0,
          //     child: AnimatedBuilder(
          //       animation: _waveController,
          //       builder: (context, child) {
          //         return CustomPaint(
          //           size: Size(
          //             MediaQuery.of(context).size.width,
          //             200,
          //           ),
          //           painter: GreenWavePainter(_waveController.value),
          //         );
          //       },
          //     ),
          //   ),

          // Page view
          PageView.builder(
            controller: _pageController,
            onPageChanged: _onPageChanged,
            itemCount: _pages.length,
            itemBuilder: (context, index) {
              return OnboardingPageWidget(
                page: _pages[index],
                isActive: index == _currentPage,
              );
            },
          ),

          // Green wave at bottom (for first 3 pages)
          if (_currentPage < _pages.length - 1)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: AnimatedBuilder(
                animation: _waveController,
                builder: (context, child) {
                  return CustomPaint(
                    size: Size(
                      MediaQuery.of(context).size.width,
                      200,
                    ),
                    painter: GreenWavePainter(_waveController.value),
                  );
                },
              ),
            ),

          // Navigation button
          Positioned(
            bottom: 105,
            left: 0,
            right: 0,
            child: Center(
              child: ScaleTransition(
                scale: _buttonScaleAnimation,
                child: GestureDetector(
                  onTap: _nextPage,
                  child: _currentPage == _pages.length - 1
                      ? Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.textWhite,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.textWhite.withOpacity(0.4),
                                blurRadius: 15,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: const Text(
                            "Let's Get Started",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        )
                      : Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: AppColors.textWhite,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.grey.withOpacity(0.3),
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.secondaryDark.withOpacity(0.4),
                                blurRadius: 15,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.arrow_forward,
                            color: AppColors.primaryDark,
                            size: 45,
                          ),
                        ),
                ),
              ),
            ),
          ),

          // Page indicators
          Positioned(
            top: 60,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentPage == index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? AppColors.teal
                        : AppColors.grey.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom painter for green wave at bottom (for first 3 pages)
class GreenWavePainter extends CustomPainter {
  final double animationValue;

  GreenWavePainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.green
      ..style = PaintingStyle.fill;

    final path = Path();
    
    // Start from bottom left
    path.moveTo(0, size.height);
    
    // Left side going up
    path.lineTo(0, size.height * 0.8);
    
    // Left curve towards center
    path.quadraticBezierTo(
      size.width * 0.1,
      size.height * 0.4,
      size.width * 0.38,
      size.height * 0.3,
    );
    
    // Create circular cutout for button (center)
    final centerX = size.width * 0.5;
    final centerY = size.height * 0.3;
    final radius = 39.0;
    
    // Curve to left edge of circle
    path.lineTo(centerX - radius - 10, centerY);
    
    // Arc cutout (semicircle going down)
    path.arcToPoint(
      Offset(centerX + radius + 10, centerY),
      radius: Radius.circular(radius+8),
      clockwise: false,
    );
    
    // Right curve from center (symmetric to left)
    path.lineTo(size.width * 0.62, size.height * 0.3);
    
    path.quadraticBezierTo(
      size.width * 0.9,
      size.height * 0.4,
      size.width,
      size.height * 0.8,
    );
    
    // Right side going down
    path.lineTo(size.width, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(GreenWavePainter oldDelegate) => false;
}
