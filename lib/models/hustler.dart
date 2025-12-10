class Hustler {
  final String id;
  final String name;
  final String category; // e.g., "Hairstyling", "Tutoring"
  final String location;
  final int hustleScore;
  final double weeklyEarnings;
  final int transactionCount;
  final double averageRating;
  final int returningCustomers;
  final double growthRate; // percentage
  final double invoiceReliability; // percentage
  final List<String> badges;
  final Map<String, dynamic> metrics;

  const Hustler({
    required this.id,
    required this.name,
    required this.category,
    required this.location,
    required this.hustleScore,
    required this.weeklyEarnings,
    required this.transactionCount,
    required this.averageRating,
    required this.returningCustomers,
    required this.growthRate,
    required this.invoiceReliability,
    required this.badges,
    required this.metrics,
  });

  // Calculate competitive score based on weighted metrics
  double get competitiveScore {
    return (weeklyEarnings * 0.25) +
           (transactionCount * 0.20) +
           (averageRating * 20.0 * 0.20) + // rating out of 5, multiply by 20 for 0-100 scale
           (growthRate * 0.20) +
           (invoiceReliability * 0.15);
  }

  // Factory for mock data
  factory Hustler.mock({
    required String id,
    required String name,
    required String category,
    required String location,
  }) {
    final random = DateTime.now().millisecondsSinceEpoch % 100;
    return Hustler(
      id: id,
      name: name,
      category: category,
      location: location,
      hustleScore: 60 + random,
      weeklyEarnings: 50.0 + (random * 2.0),
      transactionCount: 10 + (random ~/ 5),
      averageRating: 3.5 + (random / 50.0),
      returningCustomers: 3 + (random ~/ 10),
      growthRate: 10.0 + random,
      invoiceReliability: 70.0 + (random / 2),
      badges: ['First Customer', 'Growing Fast'],
      metrics: {
        'postsEarlyMorning': random > 50,
        'repliesQuickly': random > 30,
        'offersCombos': random > 40,
      },
    );
  }
}