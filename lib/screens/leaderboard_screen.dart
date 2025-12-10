import 'package:flutter/material.dart';
import '../models/leaderboard_entry.dart';
import '../models/hustler.dart';
import '../services/leaderboard_service.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _service = LeaderboardService();

  // Mock current user - in real app, this would come from auth
  late final Hustler _currentUser = _service.mockHustlers.first;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        title: const Text('🏆 HustleHub Leaderboard'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'HustleScore'),
            Tab(text: 'Weekly Earners'),
            Tab(text: 'Growth'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildLeaderboardTab('hustleScore'),
          _buildLeaderboardTab('weeklyEarners'),
          _buildLeaderboardTab('growth'),
        ],
      ),
    );
  }

  Widget _buildLeaderboardTab(String type) {
    late final List<LeaderboardEntry> entries;
    late final String title;

    switch (type) {
      case 'hustleScore':
        entries = _service.getHustleScoreLeaderboard();
        title = 'HustleScore Leaderboard';
        break;
      case 'weeklyEarners':
        entries = _service.getWeeklyEarnersLeaderboard();
        title = 'Weekly Earners Board';
        break;
      case 'growth':
        entries = _service.getGrowthLeaderboard();
        title = 'Growth Leaderboard';
        break;
      default:
        entries = [];
        title = '';
    }

    final userRank = _service.getUserRanks(_currentUser)[type] ?? 0;

    return Column(
      children: [
        // User's current rank
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.orange[50],
          child: Row(
            children: [
              const Icon(Icons.person, color: Colors.orange),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Your Rank: #$userRank in $title',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),

        // Leaderboard list
        Expanded(
          child: ListView.builder(
            itemCount: entries.length,
            itemBuilder: (context, index) {
              final entry = entries[index];
              final isCurrentUser = entry.hustler.id == _currentUser.id;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                color: isCurrentUser ? Colors.orange[50] : null,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: _getRankColor(entry.rank),
                    child: Text(
                      '${entry.rank}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(
                    entry.hustler.name,
                    style: TextStyle(
                      fontWeight: isCurrentUser ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  subtitle: Text(
                    '${entry.hustler.category} • ${entry.hustler.location}\n'
                    '${_getScoreDescription(type, entry.score)}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _formatScore(entry.score, type),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      if (entry.hustler.badges.isNotEmpty) ...[
                        const SizedBox(width: 8),
                        const Icon(Icons.verified, color: Colors.blue, size: 20),
                      ],
                    ],
                  ),
                  onTap: () => _showHustlerDetails(context, entry.hustler),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Color _getRankColor(int rank) {
    switch (rank) {
      case 1:
        return Colors.amber;
      case 2:
        return Colors.grey[400]!;
      case 3:
        return Colors.brown[300]!;
      default:
        return Colors.blue[400]!;
    }
  }

  String _getScoreDescription(String type, double score) {
    switch (type) {
      case 'hustleScore':
        return 'HustleScore: ${score.round()}';
      case 'weeklyEarners':
        return 'Performance Score: ${score.toStringAsFixed(1)}';
      case 'growth':
        return 'Growth: +${score.toStringAsFixed(1)}%';
      default:
        return '';
    }
  }

  String _formatScore(double score, String type) {
    switch (type) {
      case 'hustleScore':
        return score.round().toString();
      case 'weeklyEarners':
        return score.toStringAsFixed(1);
      case 'growth':
        return '+${score.toStringAsFixed(1)}%';
      default:
        return score.toString();
    }
  }

  void _showHustlerDetails(BuildContext context, Hustler hustler) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        builder: (context, scrollController) => Container(
          padding: const EdgeInsets.all(16),
          child: ListView(
            controller: scrollController,
            children: [
              // Header
              Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.orange[100],
                    child: Text(
                      hustler.name[0],
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.orange[800],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          hustler.name,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${hustler.category} • ${hustler.location}',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Performance Breakdown
              const Text(
                '📊 Performance Breakdown',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _buildMetricRow('Weekly Earnings', '\$${hustler.weeklyEarnings.toStringAsFixed(2)}'),
              _buildMetricRow('Transactions', hustler.transactionCount.toString()),
              _buildMetricRow('Average Rating', '${hustler.averageRating.toStringAsFixed(1)} ⭐'),
              _buildMetricRow('Growth Rate', '+${hustler.growthRate.toStringAsFixed(1)}%'),

              const SizedBox(height: 24),

              // AI Insights
              const Text(
                '🧠 What They\'re Doing Right',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ..._service.getAIInsights(hustler).map((insight) =>
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      const Icon(Icons.lightbulb, color: Colors.blue, size: 20),
                      const SizedBox(width: 8),
                      Expanded(child: Text(insight)),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Badges
              if (hustler.badges.isNotEmpty) ...[
                const Text(
                  '🏅 Achievements',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: hustler.badges.map((badge) =>
                    Chip(
                      label: Text(badge),
                      backgroundColor: Colors.blue[100],
                    ),
                  ).toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}