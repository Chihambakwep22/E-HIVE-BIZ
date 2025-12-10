import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/invoice_screen.dart';
import 'screens/marketplace_screen.dart';
import 'screens/community_forum_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/leaderboard_screen.dart';
import 'screens/ai_chat_screen.dart';
import 'screens/purchase_history_screen.dart';

class Routes {
  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String invoice = '/invoice';
  static const String history = '/history';
  static const String marketplace = '/marketplace';
  static const String insights = '/insights';
  static const String profile = '/profile';
  static const String leaderboard = '/leaderboard';
  static const String aiChat = '/ai-chat';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      splash: (_) => SplashScreen(),
      login: (_) => LoginScreen(),
      home: (_) => HomeScreen(),
      invoice: (_) => InvoiceScreen(),
      history: (_) => PurchaseHistoryScreen(),
      marketplace: (_) => MarketplaceScreen(),
      insights: (_) => CommunityForumScreen(),
      profile: (_) => ProfileScreen(),
      leaderboard: (_) => LeaderboardScreen(),
      aiChat: (_) => AiChatScreen(),
    };
  }
}
