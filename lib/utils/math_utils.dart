import 'dart:math' show pi, sin;

/// Math utility functions for animations
class MathUtils {
  /// Calculate sine wave value
  static double calculateSineWave(double value, double frequency, double amplitude) {
    return amplitude * sin(value * frequency * 2 * pi);
  }
  
  /// Linear interpolation
  static double lerp(double a, double b, double t) {
    return a + (b - a) * t;
  }
}
