import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userName: 'Gehlee Dangca',
          postContent: 'New k-drama recommendation PLEASE! i miss binge watchingggg :((',
          numOfLikes: 143,
          date: 'November 27',
          hasImage: false,
          avatarUrl: 'assets/images/avatar1.png',
        ),
        NewsFeedCard(
          userName: 'Do KyungSoo',
          postContent: 'Stream "Darling" on Youtube now!',
          numOfLikes: 91380,
          hasImage: true,
          date: 'November 28',
          avatarUrl: 'assets/images/avatar2.jpg',
          imageUrl: 'assets/images/darling.png',
        ),
      ],
    );
  }
}