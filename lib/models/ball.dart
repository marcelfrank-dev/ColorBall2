import 'dart:math';
import 'game_color.dart';

/// Represents the ball in the game
class Ball {
  double x;
  double y;
  double radius;
  double velocityY;
  GameColor color;
  
  // Movement direction: 1 = moving down, -1 = moving up
  int direction;
  
  Ball({
    required this.x,
    required this.y,
    this.radius = 30.0,
    this.velocityY = 200.0,
    this.color = GameColor.red,
    this.direction = 1,
  });
  
  /// Update ball position based on delta time
  void update(double dt) {
    y += velocityY * direction * dt;
  }
  
  /// Check if ball has reached the top boundary
  bool hasReachedTop(double topBoundary) {
    return y - radius <= topBoundary;
  }
  
  /// Check if ball has reached the bottom boundary
  bool hasReachedBottom(double bottomBoundary) {
    return y + radius >= bottomBoundary;
  }
  
  /// Reverse the ball direction
  void reverseDirection() {
    direction *= -1;
  }
  
  /// Increase ball speed by a percentage
  void increaseSpeed(double percentage) {
    velocityY *= (1 + percentage);
  }
  
  /// Reset ball to initial state
  void reset({required double centerX, required double centerY}) {
    x = centerX;
    y = centerY;
    velocityY = 200.0;
    direction = 1;
    color = GameColor.values[Random().nextInt(GameColor.values.length)];
  }
  
  /// Change ball color
  void changeColor(GameColor newColor) {
    color = newColor;
  }
}
