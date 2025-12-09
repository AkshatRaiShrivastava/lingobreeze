import 'package:flutter/material.dart';
import 'package:lingobreeze/utils/colors.dart';

/// Language selection chip with animation
class LanguageChip extends StatefulWidget {
  final String language;
  final bool isSelected;
  final VoidCallback onTap;
  final int index;

  const LanguageChip({
    super.key,
    required this.language,
    required this.isSelected,
    required this.onTap,
    required this.index,
  });

  @override
  State<LanguageChip> createState() => _LanguageChipState();
}

class _LanguageChipState extends State<LanguageChip>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 400 + (widget.index * 50)),
      vsync: this,
    );
    
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.elasticOut,
      ),
    );
    
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeIn,
      ),
    );
    
    // Staggered animation entrance
    Future.delayed(Duration(milliseconds: widget.index * 50), () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: widget.isSelected
                  ? AppColors.teal.withOpacity(0.2)
                  : AppColors.secondaryDark,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: widget.isSelected
                    ? AppColors.teal
                    : AppColors.secondaryDark,
                width: 2,
              ),
            ),
            child: Text(
              widget.language,
              style: TextStyle(
                color: widget.isSelected ? AppColors.teal : AppColors.textWhite,
                fontSize: 16,
                fontWeight: widget.isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
