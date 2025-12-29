/// Represents a player's score entry in the leaderboard
class LeaderboardEntry {
  final String id;
  final String playerName;
  final int score;
  final DateTime timestamp;
  
  LeaderboardEntry({
    required this.id,
    required this.playerName,
    required this.score,
    required this.timestamp,
  });
  
  /// Create from JSON map
  factory LeaderboardEntry.fromJson(Map<String, dynamic> json) {
    return LeaderboardEntry(
      id: json['id'] as String,
      playerName: json['playerName'] as String,
      score: json['score'] as int,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }
  
  /// Convert to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'playerName': playerName,
      'score': score,
      'timestamp': timestamp.toIso8601String(),
    };
  }
  
  @override
  String toString() {
    return 'LeaderboardEntry(playerName: $playerName, score: $score)';
  }
}
