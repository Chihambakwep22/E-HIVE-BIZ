import 'package:flutter/material.dart';

class CommunityForumScreen extends StatelessWidget {
  final List<Map<String, String>> forumPosts = const [
    {'user': 'John Doe', 'message': 'Great tips on starting a business!', 'time': '2 hours ago'},
    {'user': 'Jane Smith', 'message': 'Anyone know good suppliers for gadgets?', 'time': '4 hours ago'},
    {'user': 'Mike Johnson', 'message': 'Shared my first invoice today. Excited!', 'time': '1 day ago'},
    {'user': 'Sarah Lee', 'message': 'Tips for marketing on social media?', 'time': '2 days ago'},
  ];

  const CommunityForumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Community Forum'),
        backgroundColor: Colors.blue,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue[50]!, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(12),
                itemCount: forumPosts.length,
                itemBuilder: (_, i) => Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  margin: EdgeInsets.symmetric(vertical: 4),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue[100],
                      child: Icon(Icons.person, color: Colors.blue[700]),
                    ),
                    title: Text(forumPosts[i]['user']!, style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(forumPosts[i]['message']!),
                    trailing: Text(forumPosts[i]['time']!, style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Show dialog for posting
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text('New Post'),
              content: TextField(
                decoration: InputDecoration(hintText: 'Share your thoughts...'),
                maxLines: 3,
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
                ElevatedButton(onPressed: () => Navigator.pop(context), child: Text('Post')),
              ],
            ),
          );
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
    );
  }
}
