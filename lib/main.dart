import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/game_screen.dart';
import 'screens/menu_screen.dart';
import 'screens/leaderboard_screen.dart';
import 'services/game_service.dart';
import 'services/leaderboard_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Force landscape orientation
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  
  // Hide system UI for immersive experience
  await SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.immersiveSticky,
  );
  
  final prefs = await SharedPreferences.getInstance();
  final leaderboardService = LeaderboardService(prefs);
  final gameService = GameService();
  
  runApp(ColorBall2App(
    leaderboardService: leaderboardService,
    gameService: gameService,
  ));
}

class ColorBall2App extends StatelessWidget {
  final LeaderboardService leaderboardService;
  final GameService gameService;
  
  const ColorBall2App({
    super.key,
    required this.leaderboardService,
    required this.gameService,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ColorBall2',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: MenuScreen(
        leaderboardService: leaderboardService,
        gameService: gameService,
      ),
      routes: {
        '/game': (context) => GameScreen(
          leaderboardService: leaderboardService,
          gameService: gameService,
        ),
        '/leaderboard': (context) => LeaderboardScreen(
          leaderboardService: leaderboardService,
        ),
      },
    );
  }
}
