import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await Future.delayed(const Duration(seconds: 2));
          },
          child: CustomScrollView(
            slivers: [
              _buildAppBar(),
              _buildAnnouncementCard(),
              _buildRecentlyViewedUsers(),
              _buildStories(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      title: Row(children: [Image.asset(currentUser["image"]!, width: 30)]),
      actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.add))],
    );
  }

  Widget _buildAnnouncementCard() {
    return SliverToBoxAdapter(
      child: Card(
        child: Column(
          children: [
            Text(announcement["title"]!),
            Text(announcement["description"]!),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentlyViewedUsers() {
    final screenWidth = MediaQuery.of(context).size.width;
    final avatarCardDimension = (screenWidth - 32 - 40) / 5;

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          spacing: 10,
          children: recentlyViewed
              .map(
                (user) => Card(
                  elevation: 2,
                  margin: EdgeInsets.zero,
                  shape: CircleBorder(),
                  clipBehavior: Clip.hardEdge,
                  child: Container(
                    width: avatarCardDimension,
                    height: avatarCardDimension,
                    padding: const EdgeInsets.all(4),
                    child: ClipOval(
                      child: Image.asset(user["image"], fit: BoxFit.cover),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  Widget _buildStories() {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final storyCardWidth = (screenWidth - 32 - 40) / 2.5;
    final storyCardHeight = (screenHeight) / 4;

    return SliverToBoxAdapter(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
        child: Row(
          spacing: 10,
          children: stories
              .map(
                (story) => Card(
                  margin: EdgeInsets.zero,

                  // clipBehavior: Clip.hardEdge,
                  child: Container(
                    width: storyCardWidth,
                    height: storyCardHeight,
                    color: Colors.red,
                    child: Image.asset(story["thumbnail"], fit: BoxFit.cover),
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}

const currentUser = {
  "name": "Romina",
  "image": "assets/images/avatar_user.png",
};

const announcement = {
  "title": "Announcement",
  "description":
      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
};

const List<Map<String, dynamic>> recentlyViewed = [
  {"name": "Romina", "image": "assets/images/avatar_1.png"},
  {"name": "Romina", "image": "assets/images/avatar_2.png"},
  {"name": "Romina", "image": "assets/images/avatar_3.png"},
  {"name": "Romina", "image": "assets/images/avatar_4.png"},
  {"name": "Romina", "image": "assets/images/avatar_5.png"},
];

const List<Map<String, dynamic>> stories = [
  {"thumbnail": "assets/images/story_1.png", "live": true},
  {"thumbnail": "assets/images/story_2.png", "live": false},
  {"thumbnail": "assets/images/story_3.png", "live": false},
  {"thumbnail": "assets/images/story_4.png", "live": false},
];
