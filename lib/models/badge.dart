class Badge {
  final String id;
  final String name;
  final String description;
  final String icon;
  final String category; // 'earnings', 'growth', 'consistency', 'rating'
  final int rarity; // 1-5, 5 being rarest

  const Badge({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.category,
    required this.rarity,
  });

  // Predefined badges
  static const List<Badge> allBadges = [
    Badge(
      id: 'top_earner_week',
      name: 'Top Earner of the Week',
      description: 'Earned the most this week',
      icon: '🏆',
      category: 'earnings',
      rarity: 4,
    ),
    Badge(
      id: 'fastest_growing',
      name: 'Fastest Growing Hustler',
      description: 'Highest growth rate this month',
      icon: '📈',
      category: 'growth',
      rarity: 4,
    ),
    Badge(
      id: 'highest_rated',
      name: 'Highest Rated',
      description: 'Best customer ratings',
      icon: '⭐',
      category: 'rating',
      rarity: 3,
    ),
    Badge(
      id: 'consistency_king',
      name: 'Consistency King',
      description: 'Most consistent performer',
      icon: '👑',
      category: 'consistency',
      rarity: 5,
    ),
    Badge(
      id: 'first_customer',
      name: 'First Customer',
      description: 'Got your first customer',
      icon: '🎯',
      category: 'earnings',
      rarity: 1,
    ),
    Badge(
      id: 'ten_transactions',
      name: '10 Transactions',
      description: 'Completed 10 transactions',
      icon: '🔥',
      category: 'consistency',
      rarity: 2,
    ),
  ];

  static Badge? getById(String id) {
    return allBadges.firstWhere((badge) => badge.id == id);
  }
}