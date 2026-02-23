import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class HomeScreen extends StatelessWidget {
  // Sample data para sa posts
  final List<Map<String, String>> posts = [
    {
      'username': 'ALEXANDER',
      'userImage': 'JD',
      'content': 'Create our famous artist #summer #weekend',
      'imageUrl': 'https://images.pexels.com/photos/1070534/pexels-photo-1070534.jpeg?cs=srgb&dl=pexels-steve-1070534.jpg&fm=jpg',
      'time': '2 hours ago'
    },
    {
      'username': 'jane_smith',
      'userImage': 'JS',
      'content': 'Just finished reading this amazing book! Highly recommended ',
      'imageUrl': 'https://picsum.photos/400/300?random=2',
      'time': '5 hours ago'
    },
    {
      'username': 'mike_wilson',
      'userImage': 'MW',
      'content': 'Coffee and coding ️ Perfect combination!',
      'imageUrl': 'https://picsum.photos/400/300?random=3',
      'time': '1 day ago'
    },
    {
      'username': 'sarah_joy',
      'userImage': 'SJ',
      'content': 'Beautiful sunset at the beach ',
      'imageUrl': 'https://picsum.photos/400/300?random=4',
      'time': '1 day ago'
    },
    {
      'username': 'alex_king',
      'userImage': 'AK',
      'content': 'Working out!  #fitness #health',
      'imageUrl': 'https://picsum.photos/400/300?random=5',
      'time': '2 days ago'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'SocialFeed',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_outlined, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.message_outlined, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(  // ITO ANG SCROLLVIEW
        itemCount: posts.length,
        itemBuilder: (context, index) {
          return PostCard(
            username: posts[index]['username']!,
            userImage: posts[index]['userImage']!,
            content: posts[index]['content']!,
            imageUrl: posts[index]['imageUrl']!,
            time: posts[index]['time']!,
          );
        },
      ),
    );
  }
}