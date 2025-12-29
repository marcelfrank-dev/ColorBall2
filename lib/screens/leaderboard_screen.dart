import 'package:flutter/material.dart';
import '../models/leaderboard_entry.dart';
import '../services/leaderboard_service.dart';

/// Leaderboard screen showing top scores
class LeaderboardScreen extends StatefulWidget {
  final LeaderboardService leaderboardService;
  
  const LeaderboardScreen({
    super.key,
    required this.leaderboardService,
  });
  
  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  List<LeaderboardEntry> _entries = [];
  String? _currentPlayerName;
  
  @override
  void initState() {
    super.initState();
    _loadLeaderboard();
  }
  
  void _loadLeaderboard() {
    setState(() {
      _entries = widget.leaderboardService.getLeaderboard();
      _currentPlayerName = widget.leaderboardService.getPlayerName();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.deepPurple[900]!,
              Colors.black,
              Colors.deepPurple[800]!,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    const SizedBox(width: 20),
                    const Icon(
                      Icons.leaderboard,
                      color: Colors.orange,
                      size: 36,
                    ),
                    const SizedBox(width: 15),
                    const Text(
                      'Leaderboard',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    // Player rank display
                    if (_currentPlayerName != null) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.person, color: Colors.white70),
                            const SizedBox(width: 10),
                            Text(
                              _currentPlayerName!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(width: 15),
                            const Icon(
                              Icons.emoji_events,
                              color: Colors.amber,
                              size: 20,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              '${widget.leaderboardService.getPlayerHighScore()}',
                              style: const TextStyle(
                                color: Colors.amber,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              
              // Leaderboard list
              Expanded(
                child: _entries.isEmpty
                    ? _buildEmptyState()
                    : _buildLeaderboardList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.emoji_events_outlined,
            size: 80,
            color: Colors.white.withOpacity(0.3),
          ),
          const SizedBox(height: 20),
          Text(
            'No scores yet!',
            style: TextStyle(
              fontSize: 24,
              color: Colors.white.withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Be the first to set a high score!',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white.withOpacity(0.3),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildLeaderboardList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
      itemCount: _entries.length,
      itemBuilder: (context, index) {
        final entry = _entries[index];
        final isCurrentPlayer = entry.playerName == _currentPlayerName;
        final rank = index + 1;
        
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 5),
          decoration: BoxDecoration(
            color: isCurrentPlayer
                ? Colors.deepPurple.withOpacity(0.4)
                : Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(15),
            border: isCurrentPlayer
                ? Border.all(color: Colors.deepPurple, width: 2)
                : null,
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 10,
            ),
            leading: _buildRankBadge(rank),
            title: Text(
              entry.playerName,
              style: TextStyle(
                fontSize: 18,
                fontWeight: isCurrentPlayer 
                    ? FontWeight.bold 
                    : FontWeight.normal,
                color: Colors.white,
              ),
            ),
            subtitle: Text(
              _formatDate(entry.timestamp),
              style: TextStyle(
                color: Colors.white.withOpacity(0.5),
                fontSize: 12,
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.stars, color: Colors.amber, size: 24),
                const SizedBox(width: 8),
                Text(
                  '${entry.score}',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  
  Widget _buildRankBadge(int rank) {
    Color badgeColor;
    IconData? icon;
    
    switch (rank) {
      case 1:
        badgeColor = Colors.amber;
        icon = Icons.emoji_events;
        break;
      case 2:
        badgeColor = Colors.grey[400]!;
        icon = Icons.emoji_events;
        break;
      case 3:
        badgeColor = Colors.brown[400]!;
        icon = Icons.emoji_events;
        break;
      default:
        badgeColor = Colors.white.withOpacity(0.3);
        icon = null;
    }
    
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: badgeColor.withOpacity(0.2),
        shape: BoxShape.circle,
        border: Border.all(color: badgeColor, width: 2),
      ),
      child: Center(
        child: icon != null
            ? Icon(icon, color: badgeColor, size: 28)
            : Text(
                '#$rank',
                style: TextStyle(
                  color: badgeColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
      ),
    );
  }
  
  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}
