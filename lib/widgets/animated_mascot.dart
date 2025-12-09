import 'package:flutter/material.dart';

/// Animated mascot widget (frog character)
class AnimatedMascot extends StatefulWidget {
  final double size;

  const AnimatedMascot({super.key, this.size = 120});

  @override
  State<AnimatedMascot> createState() => _AnimatedMascotState();
}

class _AnimatedMascotState extends State<AnimatedMascot>
    with TickerProviderStateMixin {
  late AnimationController _bounceController;
  late AnimationController _waveController;
  late Animation<double> _bounceAnimation;
  late Animation<double> _waveAnimation;

  @override
  void initState() {
    super.initState();

    // Bounce animation (continuous)
    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _bounceAnimation = Tween<double>(begin: 0, end: 10).animate(
      CurvedAnimation(
        parent: _bounceController,
        curve: Curves.easeInOut,
      ),
    );

    // Wave animation (hand waving)
    _waveController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _waveAnimation = Tween<double>(begin: 0, end: 0.3).animate(
      CurvedAnimation(
        parent: _waveController,
        curve: Curves.easeInOut,
      ),
    );

    // Start animations
    _bounceController.repeat(reverse: true);
    _animateWave();
  }

  void _animateWave() async {
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      await _waveController.forward();
      await _waveController.reverse();
      _animateWave();
    }
  }

  @override
  void dispose() {
    _bounceController.dispose();
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_bounceController, _waveController]),
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, -_bounceAnimation.value),
          child: Transform.rotate(
            angle: _waveAnimation.value,
            child: Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF7ED321).withOpacity(0.2),
                    Colors.transparent,
                  ],
                ),
              ),
              child: Center(
                child: Text(
                  '🐸',
                  style: TextStyle(fontSize: widget.size * 0.7),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
