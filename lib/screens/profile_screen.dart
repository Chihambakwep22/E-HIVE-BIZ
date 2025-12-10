import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final int score = 78;
  final String name = 'Demo User';

  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile & Achievements'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(
            children: [
              CircleAvatar(radius: 30, child: Icon(Icons.person_outline)),
              SizedBox(width: 12),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(name, style: TextStyle(fontSize: 18)),
                SizedBox(height: 4),
                Text('HiveScore: $score', style: TextStyle(color: Colors.grey)),
              ])
            ],
          ),
          SizedBox(height: 20),
          Text('Achievements', style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Wrap(spacing: 8, children: [
            Chip(label: Text('First Customer')),
            Chip(label: Text('10 Transactions')),
            Chip(label: Text('HustleScore 70+')),
          ]),
          SizedBox(height: 20),
          Text('Settings', style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          ListTile(
            leading: Icon(Icons.phone_android),
            title: Text('USSD / Offline Mode'),
            subtitle: Text('Set up USSD for button-phone access'),
          ),
        ]),
      ),
    );
  }
}
