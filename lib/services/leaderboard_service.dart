import '../models/hustler.dart';
import '../models/leaderboard_entry.dart';

class LeaderboardService {
  static final LeaderboardService _instance = LeaderboardService._internal();
  factory LeaderboardService() => _instance;
  LeaderboardService._internal();

  List<Hustler> get mockHustlers => _mockHustlers;

  // Mock data - in real app, this would come from API
  final List<Hustler> _mockHustlers = [
    Hustler.mock(id: '1', name: 'Tinashe', category: 'Hairstyling', location: 'Bulawayo'),
    Hustler.mock(id: '2', name: 'Lisa', category: 'Tutoring', location: 'Harare'),
    Hustler.mock(id: '3', name: 'Memory', category: 'Beauty', location: 'Bulawayo'),
    Hustler.mock(id: '4', name: 'John', category: 'Tech Support', location: 'Harare'),
    Hustler.mock(id: '5', name: 'Sarah', category: 'Photography', location: 'Bulawayo'),
    Hustler.mock(id: '6', name: 'David', category: 'Delivery', location: 'Harare'),
    Hustler.mock(id: '7', name: 'Grace', category: 'Cleaning', location: 'Bulawayo'),
    Hustler.mock(id: '8', name: 'Peter', category: 'Carpentry', location: 'Harare'),
  ];

  List<LeaderboardEntry> getHustleScoreLeaderboard() {
    final sorted = _mockHustlers.toList()
      ..sort((a, b) => b.hustleScore.compareTo(a.hustleScore));

    return sorted.asMap().entries.map((entry) =>
      LeaderboardEntry.fromHustler(entry.value, entry.key + 1, 'hustleScore')
    ).toList();
  }

  List<LeaderboardEntry> getWeeklyEarnersLeaderboard() {
    final sorted = _mockHustlers.toList()
      ..sort((a, b) => b.competitiveScore.compareTo(a.competitiveScore));

    return sorted.asMap().entries.map((entry) =>
      LeaderboardEntry.fromHustler(entry.value, entry.key + 1, 'weeklyEarners')
    ).toList();
  }

  List<LeaderboardEntry> getGrowthLeaderboard() {
    final sorted = _mockHustlers.toList()
      ..sort((a, b) => b.growthRate.compareTo(a.growthRate));

    return sorted.asMap().entries.map((entry) =>
      LeaderboardEntry.fromHustler(entry.value, entry.key + 1, 'growth')
    ).toList();
  }

  // Get AI insights for a hustler
  List<String> getAIInsights(Hustler hustler) {
    final insights = <String>[];

    if (hustler.metrics['postsEarlyMorning'] == true) {
      insights.add('Posts services early in the morning when demand is high');
    }
    if (hustler.metrics['repliesQuickly'] == true) {
      insights.add('Replies to customer inquiries within 10 minutes');
    }
    if (hustler.metrics['offersCombos'] == true) {
      insights.add('Offers combo deals to increase transaction value');
    }

    if (insights.isEmpty) {
      insights.addAll([
        'Focus on quick response times',
        'Consider offering bundled services',
        'Post consistently during peak hours',
      ]);
    }

    return insights;
  }

  // Get personalized tips for current user
  List<String> getPersonalizedTips(Hustler currentUser, List<LeaderboardEntry> topPerformers) {
    final tips = <String>[];

    if (topPerformers.isNotEmpty) {
      final topEarner = topPerformers.first.hustler;

      if (currentUser.weeklyEarnings < topEarner.weeklyEarnings * 0.8) {
        tips.add('Top earners charge \$${((topEarner.weeklyEarnings / topEarner.transactionCount) - (currentUser.weeklyEarnings / currentUser.transactionCount)).round()} more per service on average');
      }

      if (currentUser.transactionCount < topPerformers.take(5).last.hustler.transactionCount) {
        tips.add('Complete ${topPerformers.take(5).last.hustler.transactionCount - currentUser.transactionCount} more transactions to reach top 5');
      }

      if (currentUser.averageRating < 4.5) {
        tips.add('Focus on customer satisfaction - top performers maintain 4.8+ ratings');
      }
    }

    return tips;
  }

  // Get user's rank in different leaderboards
  Map<String, int> getUserRanks(Hustler user) {
    final hustleScoreBoard = getHustleScoreLeaderboard();
    final weeklyEarnersBoard = getWeeklyEarnersLeaderboard();
    final growthBoard = getGrowthLeaderboard();

    return {
      'hustleScore': hustleScoreBoard.indexWhere((entry) => entry.hustler.id == user.id) + 1,
      'weeklyEarners': weeklyEarnersBoard.indexWhere((entry) => entry.hustler.id == user.id) + 1,
      'growth': growthBoard.indexWhere((entry) => entry.hustler.id == user.id) + 1,
    };
  }
}