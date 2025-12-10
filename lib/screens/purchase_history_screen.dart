import 'package:flutter/material.dart';

class PurchaseHistoryScreen extends StatelessWidget {
  const PurchaseHistoryScreen({super.key});

  final List<Map<String, String>> purchases = const [
    {'item': 'Braids - Basic', 'type': 'Purchase', 'amount': '\$5', 'date': 'Today'},
    {'item': 'Used Laptop', 'type': 'Purchase', 'amount': '\$150', 'date': 'Yesterday'},
    {'item': 'Airtime Bundle', 'type': 'Purchase', 'amount': '\$10', 'date': 'Sep 10'},
  ];

  final List<Map<String, String>> sales = const [
    {'item': 'Graphic Design Logo', 'type': 'Sale', 'amount': '\$25', 'date': 'Today'},
    {'item': 'Groceries Delivery', 'type': 'Sale', 'amount': '\$15', 'date': 'Sep 9'},
    {'item': 'Haircut Service', 'type': 'Sale', 'amount': '\$7', 'date': 'Sep 7'},
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Purchases & Sales'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.shopping_bag), text: 'Purchases'),
              Tab(icon: Icon(Icons.sell), text: 'Sales'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildList(purchases, Colors.teal),
            _buildList(sales, Colors.orange),
          ],
        ),
      ),
    );
  }

  Widget _buildList(List<Map<String, String>> data, Color color) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: data.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final entry = data[index];
        return ListTile(
          contentPadding: const EdgeInsets.all(12),
          tileColor: color.withOpacity(0.08),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          leading: CircleAvatar(
            backgroundColor: color.withOpacity(0.2),
            child: Icon(
              entry['type'] == 'Sale' ? Icons.trending_up : Icons.shopping_cart,
              color: color,
            ),
          ),
          title: Text(entry['item'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(entry['date'] ?? ''),
          trailing: Text(entry['amount'] ?? '', style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        );
      },
    );
  }
}

