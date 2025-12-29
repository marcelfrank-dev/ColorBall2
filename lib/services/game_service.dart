import 'dart:math';
import '../models/models.dart';

/// Service for managing game logic
class GameService {
  late GameState _gameState;
  final Random _random = Random();
  
  // Game boundaries (will be set based on screen size)
  double _screenWidth = 0;
  double _screenHeight = 0;
  double _gameAreaLeft = 0;
  double _gameAreaTop = 0;
  double _gameAreaBottom = 0;
  
  // Panel dimensions
  static const double panelHeight = 60.0;
  static const double panelWidth = 150.0;
  
  GameService() {
    _gameState = GameState(
      ball: Ball(x: 0, y: 0),
    );
  }
  
  GameState get gameState => _gameState;
  
  /// Initialize game with screen dimensions
  void initialize({
    required double screenWidth,
    required double screenHeight,
    required double gameAreaLeft,
  }) {
    _screenWidth = screenWidth;
    _screenHeight = screenHeight;
    _gameAreaLeft = gameAreaLeft;
    _gameAreaTop = panelHeight;
    _gameAreaBottom = screenHeight - panelHeight;
    
    final centerX = gameAreaLeft + (screenWidth - gameAreaLeft) / 2;
    final centerY = screenHeight / 2;
    
    _gameState = GameState(
      ball: Ball(
        x: centerX,
        y: centerY,
        radius: 25.0,
      ),
    );
  }
  
  /// Start a new game
  void startGame() {
    final centerX = _gameAreaLeft + (_screenWidth - _gameAreaLeft) / 2;
    final centerY = _screenHeight / 2;
    
    _gameState.reset(centerX: centerX, centerY: centerY);
    
    // Generate initial panels
    _generateTopPanel();
    _generateBottomPanel();
  }
  
  /// Update game state (called every frame)
  /// Returns true if game should continue, false if game over
  bool update(double dt) {
    if (_gameState.status != GameStatus.playing) {
      return _gameState.status != GameStatus.gameOver;
    }
    
    // Update ball position
    _gameState.ball.update(dt);
    
    // Check boundaries and panel collisions
    if (_gameState.ball.direction == -1 && 
        _gameState.ball.hasReachedTop(_gameAreaTop)) {
      // Ball hit top
      return _handlePanelCollision(_gameState.topPanel!, isTop: true);
    }
    
    if (_gameState.ball.direction == 1 && 
        _gameState.ball.hasReachedBottom(_gameAreaBottom)) {
      // Ball hit bottom
      return _handlePanelCollision(_gameState.bottomPanel!, isTop: false);
    }
    
    return true;
  }
  
  /// Handle collision with a panel
  bool _handlePanelCollision(ColorPanel panel, {required bool isTop}) {
    if (_gameState.checkColorMatch(panel)) {
      // Correct color - add point and continue
      _gameState.addPoint();
      _gameState.ball.reverseDirection();
      
      // Generate new panel
      if (isTop) {
        _generateTopPanel();
      } else {
        _generateBottomPanel();
      }
      
      return true;
    } else {
      // Wrong color - game over
      _gameState.endGame();
      return false;
    }
  }
  
  /// Generate a new top panel with random color
  void _generateTopPanel() {
    final panelX = _gameAreaLeft + (_screenWidth - _gameAreaLeft - panelWidth) / 2;
    _gameState.topPanel = _gameState.generatePanel(
      x: panelX,
      y: 0,
      width: panelWidth,
      height: panelHeight,
      isTop: true,
    );
  }
  
  /// Generate a new bottom panel with random color
  void _generateBottomPanel() {
    final panelX = _gameAreaLeft + (_screenWidth - _gameAreaLeft - panelWidth) / 2;
    _gameState.bottomPanel = _gameState.generatePanel(
      x: panelX,
      y: _screenHeight - panelHeight,
      width: panelWidth,
      height: panelHeight,
      isTop: false,
    );
  }
  
  /// Change ball color
  void changeBallColor(GameColor color) {
    _gameState.ball.changeColor(color);
  }
  
  /// Pause the game
  void pauseGame() {
    if (_gameState.status == GameStatus.playing) {
      _gameState.status = GameStatus.paused;
    }
  }
  
  /// Resume the game
  void resumeGame() {
    if (_gameState.status == GameStatus.paused) {
      _gameState.status = GameStatus.playing;
    }
  }
  
  /// Get current score
  int get score => _gameState.score;
  
  /// Get high score
  int get highScore => _gameState.highScore;
  
  /// Check if game is over
  bool get isGameOver => _gameState.status == GameStatus.gameOver;
  
  /// Check if game is playing
  bool get isPlaying => _gameState.status == GameStatus.playing;
}
