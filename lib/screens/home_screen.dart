import 'package:flutter/material.dart';
import '../widgets/hive_score_card.dart';
import '../widgets/quick_action_tile.dart';
import '../routes.dart';

class HomeScreen extends StatelessWidget {
  final double earnings = 420.50;
  final int hiveScore = 78;

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWeb = screenWidth > 600;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.blue[800],
        elevation: 8,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.hive, color: Colors.white),
            SizedBox(width: 8),
            Text(
              'E-Hive Biz',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: CircleAvatar(
              radius: 16,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 20, color: Colors.blue[800]),
            ),
            onPressed: () {
              Navigator.pushNamed(context, Routes.profile);
            },
          ),
          SizedBox(width: 8),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue[50]!, Colors.purple[50]!, Colors.teal[50]!, Colors.white],
            stops: [0.0, 0.33, 0.66, 1.0],
          ),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: isWeb ? 32 : 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Welcome Message - Centered
              Container(
                margin: EdgeInsets.only(bottom: 16),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue[400]!, Colors.purple[400]!, Colors.teal[400]!],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.3),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      'Welcome back, Hustler!',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Ready to hustle and grow your business?',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.9),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              // Hive Score Card - Reduced size
              HiveScoreCard(
                score: hiveScore,
                earnings: earnings,
              ),
              SizedBox(height: 20),

              // Quick Actions
              Row(
                children: [
                  Icon(Icons.flash_on, color: Colors.blue[600], size: 22),
                  SizedBox(width: 8),
                  Text('Quick Actions',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Colors.blue[800])),
                ],
              ),
              SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    QuickActionTile(
                      icon: Icons.storefront,
                      label: 'Market',
                      color: Colors.teal[400],
                      onTap: () {
                        Navigator.pushNamed(context, Routes.marketplace);
                      },
                    ),
                    SizedBox(width: 16),
                    QuickActionTile(
                      icon: Icons.smart_toy,
                      label: 'Ask Hive',
                      color: Colors.green[400],
                      onTap: () {
                        Navigator.pushNamed(context, Routes.aiChat);
                      },
                    ),
                    SizedBox(width: 16),
                    QuickActionTile(
                      icon: Icons.history,
                      label: 'Purchases & Sales',
                      color: Colors.blue[500],
                      onTap: () {
                        Navigator.pushNamed(context, Routes.history);
                      },
                    ),
                    SizedBox(width: 16),
                    QuickActionTile(
                      icon: Icons.insights,
                      label: 'Community',
                      color: Colors.blue[600],
                      onTap: () {
                        Navigator.pushNamed(context, Routes.insights);
                      },
                    ),
                    SizedBox(width: 16),
                    QuickActionTile(
                      icon: Icons.leaderboard,
                      label: 'Leaders',
                      color: Colors.orange[400],
                      onTap: () {
                        Navigator.pushNamed(context, Routes.leaderboard);
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),

              // Recent Activity
              Row(
                children: [
                  Icon(Icons.history, color: Colors.blue[600], size: 20),
                  SizedBox(width: 8),
                  Text('Recent Activity',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[800])),
                ],
              ),
              SizedBox(height: 12),
              Column(
                children: [
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    margin: EdgeInsets.only(bottom: 12),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.blue[50]!, Colors.white],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ListTile(
                        contentPadding: EdgeInsets.all(12),
                        leading: CircleAvatar(
                            backgroundColor: Colors.blue[100],
                            radius: 24,
                            child: Icon(Icons.money, color: Colors.blue[700], size: 22)),
                        title: Text('Payment received', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        subtitle: Text('Customer: Tendai • 3 days ago', style: TextStyle(fontSize: 12)),
                        trailing: Text('\$12.00',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: Colors.blue[700])),
                      ),
                    ),
                  ),
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    margin: EdgeInsets.only(bottom: 12),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.blue[50]!, Colors.white],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ListTile(
                        contentPadding: EdgeInsets.all(12),
                        leading: CircleAvatar(
                            backgroundColor: Colors.blue[100],
                            radius: 24,
                            child: Icon(Icons.receipt, color: Colors.blue[700], size: 22)),
                        title: Text('Invoice sent', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        subtitle: Text('Customer: Beauty Salon • 6 days ago', style: TextStyle(fontSize: 12)),
                        trailing: Icon(Icons.check_circle, color: Colors.blue[700], size: 22),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),

              // Achievements
              Row(
                children: [
                  Icon(Icons.star, color: Colors.blue[600], size: 20),
                  SizedBox(width: 8),
                  Text('Achievements',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[800])),
                ],
              ),
              SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.blue[100]!, Colors.blue[200]!],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.2),
                          blurRadius: 6,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.emoji_events, color: Colors.blue[800], size: 18),
                        SizedBox(width: 6),
                        Text('First Customer', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.amber[200]!, Colors.amber[300]!],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.amber.withOpacity(0.2),
                          blurRadius: 6,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.trending_up, color: Colors.amber[900], size: 18),
                        SizedBox(width: 6),
                        Text('10 Transactions', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.blue[200]!, Colors.blue[300]!],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.2),
                          blurRadius: 6,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.star, color: Colors.blue[900], size: 18),
                        SizedBox(width: 6),
                        Text('HustleScore 70+', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),

              // USSD / Offline Section
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.indigo[50]!, Colors.indigo[100]!],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.indigo.withOpacity(0.2),
                        blurRadius: 10,
                        offset: Offset(0, 5))
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.phone_android, color: Colors.indigo[600], size: 22),
                        SizedBox(width: 10),
                        Text('USSD / Offline Access',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.indigo[800])),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text(
                        '📱 Even without internet, create invoices or check your HustleScore using USSD.',
                        style: TextStyle(fontSize: 13, color: Colors.indigo[700])),
                    SizedBox(height: 12),
                    Center(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pushNamed(context, Routes.marketplace);
                        },
                        icon: Icon(Icons.phone_in_talk, size: 18),
                        label: Text('Open USSD Flow'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo[700],
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                              horizontal: 24, vertical: 12),
                          shape: StadiumBorder(),
                          textStyle: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 13),
                          elevation: 4,
                          shadowColor: Colors.indigo.withOpacity(0.3),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),

              // Tips Section - Moved to bottom
              Container(
                margin: EdgeInsets.only(bottom: 16),
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.teal[100]!, Colors.teal[200]!],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.teal.withOpacity(0.2),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.lightbulb_outline, color: Colors.teal[800], size: 24),
                    SizedBox(width: 12),
                    Flexible(
                      child: Text(
                        '💡 Tip: Keep hustling to increase your HiveScore and unlock new opportunities!',
                        style: TextStyle(
                          color: Colors.teal[900],
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
