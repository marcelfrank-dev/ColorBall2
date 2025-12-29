import 'dart:math';
import 'game_color.dart';

/// Represents a color panel at the top or bottom of the screen
class ColorPanel {
  final double x;
  final double y;
  final double width;
  final double height;
  final GameColor color;
  final bool isTop;
  
  ColorPanel({
    required this.x,
    required this.y,
    required this.width,
    required this.height,
    required this.color,
    required this.isTop,
  });
  
  /// Create a panel with a random color
  factory ColorPanel.random({
    required double x,
    required double y,
    required double width,
    required double height,
    required bool isTop,
  }) {
    final randomColor = GameColor.values[Random().nextInt(GameColor.values.length)];
    return ColorPanel(
      x: x,
      y: y,
      width: width,
      height: height,
      color: randomColor,
      isTop: isTop,
    );
  }
  
  /// Check if a point is within the panel bounds
  bool containsPoint(double px, double py, double radius) {
    if (isTop) {
      return py - radius <= y + height;
    } else {
      return py + radius >= y;
    }
  }
}
