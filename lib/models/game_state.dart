import 'ball.dart';
import 'color_panel.dart';
import 'game_color.dart';

/// Represents the current state of the game
enum GameStatus {
  menu,
  playing,
  paused,
  gameOver,
}

/// Holds all game state information
class GameState {
  Ball ball;
  ColorPanel? topPanel;
  ColorPanel? bottomPanel;
  int score;
  int highScore;
  GameStatus status;
  double speedMultiplier;
  
  GameState({
    required this.ball,
    this.topPanel,
    this.bottomPanel,
    this.score = 0,
    this.highScore = 0,
    this.status = GameStatus.menu,
    this.speedMultiplier = 1.0,
  });
  
  /// Reset game state for a new game
  void reset({required double centerX, required double centerY}) {
    ball.reset(centerX: centerX, centerY: centerY);
    score = 0;
    speedMultiplier = 1.0;
    status = GameStatus.playing;
    topPanel = null;
    bottomPanel = null;
  }
  
  /// Add a point to the score
  void addPoint() {
    score++;
    if (score > highScore) {
      highScore = score;
    }
    // Increase speed by 5% per point
    speedMultiplier += 0.05;
    ball.velocityY = 200.0 * speedMultiplier;
  }
  
  /// End the game
  void endGame() {
    status = GameStatus.gameOver;
  }
  
  /// Check if ball color matches panel color
  bool checkColorMatch(ColorPanel panel) {
    return ball.color == panel.color;
  }
  
  /// Generate a new panel at the specified position
  ColorPanel generatePanel({
    required double x,
    required double y,
    required double width,
    required double height,
    required bool isTop,
  }) {
    return ColorPanel.random(
      x: x,
      y: y,
      width: width,
      height: height,
      isTop: isTop,
    );
  }
}
