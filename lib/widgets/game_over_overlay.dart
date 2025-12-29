import 'package:flutter/material.dart';

/// Game over overlay with score and options
class GameOverOverlay extends StatelessWidget {
  final int score;
  final int highScore;
  final bool isNewHighScore;
  final VoidCallback onPlayAgain;
  final VoidCallback onMainMenu;
  final VoidCallback onLeaderboard;
  
  const GameOverOverlay({
    super.key,
    required this.score,
    required this.highScore,
    required this.isNewHighScore,
    required this.onPlayAgain,
    required this.onMainMenu,
    required this.onLeaderboard,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.85),
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(40),
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.deepPurple.withOpacity(0.3),
                blurRadius: 30,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Game Over title
              const Text(
                'GAME OVER',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                  shadows: [
                    Shadow(
                      color: Colors.redAccent,
                      blurRadius: 20,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              
              // Score display
              Text(
                'Score: $score',
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              
              if (isNewHighScore) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.celebration, color: Colors.black),
                      SizedBox(width: 8),
                      Text(
                        'NEW HIGH SCORE!',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              
              const SizedBox(height: 10),
              Text(
                'Best: $highScore',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white.withOpacity(0.7),
                ),
              ),
              
              const SizedBox(height: 40),
              
              // Buttons
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _GameOverButton(
                    label: 'Play Again',
                    icon: Icons.replay,
                    color: Colors.green,
                    onPressed: onPlayAgain,
                  ),
                  const SizedBox(width: 20),
                  _GameOverButton(
                    label: 'Leaderboard',
                    icon: Icons.leaderboard,
                    color: Colors.orange,
                    onPressed: onLeaderboard,
                  ),
                  const SizedBox(width: 20),
                  _GameOverButton(
                    label: 'Menu',
                    icon: Icons.home,
                    color: Colors.blue,
                    onPressed: onMainMenu,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GameOverButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;
  
  const _GameOverButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onPressed,
  });
  
  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      icon: Icon(icon),
      label: Text(
        label,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
