import 'package:flutter/material.dart';

/// The four game colors used for the ball and panels
enum GameColor {
  red,
  green,
  yellow,
  blue,
}

extension GameColorExtension on GameColor {
  Color get color {
    switch (this) {
      case GameColor.red:
        return const Color(0xFFE53935);
      case GameColor.green:
        return const Color(0xFF43A047);
      case GameColor.yellow:
        return const Color(0xFFFFEB3B);
      case GameColor.blue:
        return const Color(0xFF1E88E5);
    }
  }
  
  Color get darkColor {
    switch (this) {
      case GameColor.red:
        return const Color(0xFFB71C1C);
      case GameColor.green:
        return const Color(0xFF1B5E20);
      case GameColor.yellow:
        return const Color(0xFFF9A825);
      case GameColor.blue:
        return const Color(0xFF0D47A1);
    }
  }
  
  String get name {
    switch (this) {
      case GameColor.red:
        return 'Red';
      case GameColor.green:
        return 'Green';
      case GameColor.yellow:
        return 'Yellow';
      case GameColor.blue:
        return 'Blue';
    }
  }
}
