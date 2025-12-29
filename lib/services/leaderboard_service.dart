import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/leaderboard_entry.dart';

/// Service for managing leaderboard data
class LeaderboardService {
  final SharedPreferences _prefs;
  static const String _leaderboardKey = 'leaderboard';
  static const String _playerNameKey = 'playerName';
  static const int _maxEntries = 100;
  
  LeaderboardService(this._prefs);
  
  /// Get current player name
  String? getPlayerName() {
    return _prefs.getString(_playerNameKey);
  }
  
  /// Set player name
  Future<void> setPlayerName(String name) async {
    await _prefs.setString(_playerNameKey, name);
  }
  
  /// Get all leaderboard entries sorted by score (highest first)
  List<LeaderboardEntry> getLeaderboard() {
    final jsonString = _prefs.getString(_leaderboardKey);
    if (jsonString == null) return [];
    
    final List<dynamic> jsonList = json.decode(jsonString);
    final entries = jsonList
        .map((e) => LeaderboardEntry.fromJson(e as Map<String, dynamic>))
        .toList();
    
    entries.sort((a, b) => b.score.compareTo(a.score));
    return entries;
  }
  
  /// Add a new score to the leaderboard
  Future<LeaderboardEntry?> addScore(int score) async {
    final playerName = getPlayerName();
    if (playerName == null || playerName.isEmpty) return null;
    
    final entry = LeaderboardEntry(
      id: const Uuid().v4(),
      playerName: playerName,
      score: score,
      timestamp: DateTime.now(),
    );
    
    final entries = getLeaderboard();
    entries.add(entry);
    entries.sort((a, b) => b.score.compareTo(a.score));
    
    // Keep only top entries
    final trimmedEntries = entries.take(_maxEntries).toList();
    
    final jsonString = json.encode(trimmedEntries.map((e) => e.toJson()).toList());
    await _prefs.setString(_leaderboardKey, jsonString);
    
    return entry;
  }
  
  /// Get high score for current player
  int getPlayerHighScore() {
    final playerName = getPlayerName();
    if (playerName == null) return 0;
    
    final entries = getLeaderboard();
    final playerEntries = entries.where((e) => e.playerName == playerName);
    if (playerEntries.isEmpty) return 0;
    
    return playerEntries.map((e) => e.score).reduce((a, b) => a > b ? a : b);
  }
  
  /// Get global high score
  int getGlobalHighScore() {
    final entries = getLeaderboard();
    if (entries.isEmpty) return 0;
    return entries.first.score;
  }
  
  /// Get player rank
  int? getPlayerRank() {
    final playerName = getPlayerName();
    if (playerName == null) return null;
    
    final entries = getLeaderboard();
    for (int i = 0; i < entries.length; i++) {
      if (entries[i].playerName == playerName) {
        return i + 1;
      }
    }
    return null;
  }
  
  /// Clear all leaderboard data
  Future<void> clearLeaderboard() async {
    await _prefs.remove(_leaderboardKey);
  }
}
