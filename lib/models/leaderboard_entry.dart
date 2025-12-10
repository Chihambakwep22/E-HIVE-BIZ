import 'hustler.dart';

class LeaderboardEntry {
  final Hustler hustler;
  final int rank;
  final double score;
  final String leaderboardType; // 'hustleScore', 'weeklyEarners', 'growth'

  const LeaderboardEntry({
    required this.hustler,
    required this.rank,
    required this.score,
    required this.leaderboardType,
  });

  // Factory for creating entries based on different criteria
  factory LeaderboardEntry.fromHustler(Hustler hustler, int rank, String type) {
    double score;
    switch (type) {
      case 'hustleScore':
        score = hustler.hustleScore.toDouble();
        break;
      case 'weeklyEarners':
        // Combined score for transactions, rating, returning customers
        score = (hustler.transactionCount * 0.4) +
                (hustler.averageRating * 20) +
                (hustler.returningCustomers * 5);
        break;
      case 'growth':
        score = hustler.growthRate;
        break;
      default:
        score = 0;
    }

    return LeaderboardEntry(
      hustler: hustler,
      rank: rank,
      score: score,
      leaderboardType: type,
    );
  }
}