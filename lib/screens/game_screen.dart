import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import '../models/models.dart';
import '../services/services.dart';
import '../widgets/widgets.dart';

/// Main game screen
class GameScreen extends StatefulWidget {
  final LeaderboardService leaderboardService;
  final GameService gameService;
  
  const GameScreen({
    super.key,
    required this.leaderboardService,
    required this.gameService,
  });
  
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> 
    with SingleTickerProviderStateMixin {
  late Ticker _ticker;
  Duration _lastTime = Duration.zero;
  bool _isInitialized = false;
  int _previousHighScore = 0;
  
  static const double buttonPanelWidth = 100.0;
  
  @override
  void initState() {
    super.initState();
    _previousHighScore = widget.leaderboardService.getPlayerHighScore();
    
    _ticker = createTicker(_onTick);
  }
  
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _initializeGame();
      });
    }
  }
  
  void _initializeGame() {
    final size = MediaQuery.of(context).size;
    
    widget.gameService.initialize(
      screenWidth: size.width,
      screenHeight: size.height,
      gameAreaLeft: buttonPanelWidth,
    );
    
    widget.gameService.startGame();
    _lastTime = Duration.zero;
    _ticker.start();
    
    setState(() {
      _isInitialized = true;
    });
  }
  
  void _onTick(Duration elapsed) {
    if (!mounted) return;
    
    final dt = (elapsed - _lastTime).inMicroseconds / 1000000.0;
    _lastTime = elapsed;
    
    // Cap delta time to prevent large jumps
    final cappedDt = dt.clamp(0.0, 0.05);
    
    final continueGame = widget.gameService.update(cappedDt);
    
    if (!continueGame && widget.gameService.isGameOver) {
      _ticker.stop();
      _saveScore();
    }
    
    setState(() {});
  }
  
  void _saveScore() {
    final score = widget.gameService.score;
    widget.leaderboardService.addScore(score);
  }
  
  void _onColorPressed(GameColor color) {
    widget.gameService.changeBallColor(color);
    setState(() {});
  }
  
  void _playAgain() {
    _previousHighScore = widget.leaderboardService.getPlayerHighScore();
    widget.gameService.startGame();
    _lastTime = Duration.zero;
    _ticker.start();
    setState(() {});
  }
  
  void _goToMainMenu() {
    Navigator.of(context).pop();
  }
  
  void _goToLeaderboard() {
    Navigator.of(context).pushNamed('/leaderboard');
  }
  
  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }
    
    final gameState = widget.gameService.gameState;
    final size = MediaQuery.of(context).size;
    
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.deepPurple[900]!,
              Colors.black,
              Colors.deepPurple[900]!,
            ],
          ),
        ),
        child: Stack(
          children: [
            // Background grid pattern
            CustomPaint(
              size: size,
              painter: _GridPainter(),
            ),
            
            // Game area boundary lines
            Positioned(
              left: buttonPanelWidth,
              top: GameService.panelHeight,
              child: Container(
                width: size.width - buttonPanelWidth,
                height: 2,
                color: Colors.white.withOpacity(0.2),
              ),
            ),
            Positioned(
              left: buttonPanelWidth,
              bottom: GameService.panelHeight,
              child: Container(
                width: size.width - buttonPanelWidth,
                height: 2,
                color: Colors.white.withOpacity(0.2),
              ),
            ),
            
            // Top panel
            if (gameState.topPanel != null)
              ColorPanelWidget(panel: gameState.topPanel!),
            
            // Bottom panel
            if (gameState.bottomPanel != null)
              ColorPanelWidget(panel: gameState.bottomPanel!),
            
            // Ball
            BallWidget(ball: gameState.ball),
            
            // Left color button panel
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              child: ColorButtonPanel(
                width: buttonPanelWidth,
                onColorPressed: _onColorPressed,
              ),
            ),
            
            // Score display (right center)
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              child: Center(
                child: ScoreDisplay(
                  score: gameState.score,
                  highScore: _previousHighScore,
                ),
              ),
            ),
            
            // Game over overlay
            if (gameState.status == GameStatus.gameOver)
              GameOverOverlay(
                score: gameState.score,
                highScore: widget.leaderboardService.getPlayerHighScore(),
                isNewHighScore: gameState.score > _previousHighScore,
                onPlayAgain: _playAgain,
                onMainMenu: _goToMainMenu,
                onLeaderboard: _goToLeaderboard,
              ),
          ],
        ),
      ),
    );
  }
}

/// Custom painter for background grid
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.03)
      ..strokeWidth = 1;
    
    const spacing = 40.0;
    
    // Vertical lines
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    
    // Horizontal lines
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
