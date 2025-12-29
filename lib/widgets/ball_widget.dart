import 'package:flutter/material.dart';
import '../models/models.dart';

/// Widget that displays the animated ball
class BallWidget extends StatelessWidget {
  final Ball ball;
  
  const BallWidget({super.key, required this.ball});
  
  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: ball.x - ball.radius,
      top: ball.y - ball.radius,
      child: Container(
        width: ball.radius * 2,
        height: ball.radius * 2,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: ball.color.color,
          boxShadow: [
            BoxShadow(
              color: ball.color.color.withOpacity(0.6),
              blurRadius: 15,
              spreadRadius: 3,
            ),
            BoxShadow(
              color: ball.color.darkColor,
              offset: const Offset(2, 2),
              blurRadius: 5,
            ),
          ],
          gradient: RadialGradient(
            center: const Alignment(-0.3, -0.3),
            colors: [
              ball.color.color.withOpacity(0.9),
              ball.color.color,
              ball.color.darkColor,
            ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
      ),
    );
  }
}
