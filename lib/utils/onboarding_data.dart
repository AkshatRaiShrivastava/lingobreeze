import 'package:flutter/material.dart';

/// Onboarding page model
class OnboardingPage {
  final String title;
  final String subtitle;
  final String description;
  final String? emoji;
  final String characterName;
  final Color buttonColor;
  final String? imagePath;

  OnboardingPage({
    required this.title,
    this.imagePath, 
    required this.subtitle,
    required this.description,
    this.emoji,
    required this.characterName,
    required this.buttonColor
  });
}
