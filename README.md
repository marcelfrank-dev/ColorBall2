# ColorBall2 🎮

A fast-paced color matching mobile game inspired by Flappy Bird. Match the ball color with panels to score points and compete for the highest score!

## 🎯 Game Overview

ColorBall2 is a simple yet addictive game where you need quick reflexes and color recognition skills to succeed.

### How to Play

1. **Watch the Ball**: A colored ball bounces continuously between the top and bottom of the screen
2. **Match Colors**: Colored panels appear at the top and bottom where the ball will hit
3. **Tap to Change**: Use the 4 color buttons (Red, Green, Yellow, Blue) on the left to change the ball's color
4. **Score Points**: Match the ball color with the panel color when they collide to earn a point
5. **Speed Increases**: The ball gets faster with each point, making the game progressively harder
6. **Game Over**: If the ball hits a panel with a different color, the game ends!

### Features

- 🎨 **4 Vibrant Colors**: Red, Green, Yellow, and Blue
- 📈 **Progressive Difficulty**: Ball speed increases by 5% per point
- 🏆 **Leaderboard**: Compete with other players for the highest score
- 📱 **Cross-Platform**: Works on both iOS and Android
- 🌓 **Dark Theme**: Easy on the eyes with beautiful gradient backgrounds
- ⚡ **Smooth Gameplay**: 60 FPS animations for fluid experience

## 🛠️ Technical Stack

- **Framework**: Flutter 3.x
- **Language**: Dart
- **State Management**: Simple StatefulWidget (game loop)
- **Storage**: SharedPreferences (local leaderboard)
- **Platforms**: iOS 12+ / Android 5.0+

## 📁 Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   ├── ball.dart            # Ball entity
│   ├── color_panel.dart     # Color panel entity
│   ├── game_color.dart      # Color enum and extensions
│   ├── game_state.dart      # Game state management
│   └── leaderboard_entry.dart # Leaderboard data model
├── services/
│   ├── game_service.dart    # Game logic and physics
│   └── leaderboard_service.dart # Score persistence
├── screens/
│   ├── menu_screen.dart     # Main menu
│   ├── game_screen.dart     # Game play screen
│   └── leaderboard_screen.dart # Leaderboard view
└── widgets/
    ├── ball_widget.dart     # Ball rendering
    ├── color_button_panel.dart # Control buttons
    ├── color_panel_widget.dart # Target panels
    ├── game_over_overlay.dart # Game over UI
    └── score_display.dart   # Score counter
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.0 or higher
- Dart SDK 3.0 or higher
- Android Studio / Xcode for platform builds

### Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/ColorBall2.git
cd ColorBall2
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

### Building for Release

**Android:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

## 🎮 Game Configuration

Key game parameters can be adjusted in `lib/services/game_service.dart`:

| Parameter | Default | Description |
|-----------|---------|-------------|
| Ball radius | 25.0 | Size of the ball |
| Initial speed | 200.0 | Starting velocity (pixels/sec) |
| Speed increase | 5% | Speed boost per point |
| Panel height | 60.0 | Height of color panels |
| Panel width | 150.0 | Width of color panels |

## 🏆 Future Enhancements

- [ ] Online leaderboard with Firebase
- [ ] Sound effects and background music
- [ ] Power-ups (slow motion, color shield)
- [ ] Multiple game modes
- [ ] Daily/Weekly challenges
- [ ] Customizable ball skins
- [ ] Achievements system

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

---

Made with ❤️ and Flutter
