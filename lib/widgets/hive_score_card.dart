import 'package:flutter/material.dart';

class HiveScoreCard extends StatelessWidget {
  final int score;
  final double earnings;

  const HiveScoreCard({super.key, required this.score, required this.earnings});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Colors.purple[50]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.purple[100]!, Colors.purple[200]!],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.withOpacity(0.2),
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Icon(Icons.hive, size: 28, color: Colors.purple[800]),
                    SizedBox(height: 4),
                    Text('HiveScore',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.purple[900])),
                    Text('$score', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.purple[900])),
                  ],
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Earnings (this month)',
                        style: TextStyle(color: Colors.grey[700], fontSize: 12)),
                    SizedBox(height: 4),
                    Text('\$${earnings.toStringAsFixed(2)}',
                        style:
                            TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green[700])),
                    SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: (score.clamp(0, 100)) / 100,
                      backgroundColor: Colors.purple[100],
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.purple[600]!),
                      minHeight: 6,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8),
              Icon(Icons.chevron_right, color: Colors.purple[400], size: 22),
            ],
          ),
        ),
      ),
    );
  }
}
