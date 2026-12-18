import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/story_model.dart';
import '../models/post_model.dart';
import '../widgets/story_card.dart';
import '../widgets/post_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  final List<StoryModel> stories = [
    StoryModel(
      name: 'Create Story',
      image: 'assets/images/profile.png',
      profileImage: 'assets/images/profile.png',
      isCreateStory: true,
    ),
    StoryModel(
      name: 'ibrahim',
      image: 'assets/images/story1.png',
      profileImage: 'assets/images/profile.png',
    ),
    StoryModel(
      name: 'Mohamed',
      image: 'assets/images/story2.png',
      profileImage: 'assets/images/profile.png',
    ),
  ];

  final List<PostModel> posts = [
    PostModel(
      userName: 'Abdallah',
      profileImage: 'assets/images/profile.png',
      postImage: 'assets/images/post1.png',
      description: 'Enjoying my day!',
      date: '2h',
    ),
    PostModel(
      userName: 'Ali',
      profileImage: 'assets/images/profile.png',
      postImage: 'assets/images/post2.png',
      description: 'Beautiful moments.',
      date: '5h',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'facebook',
          style: TextStyle(
            color: AppColors.blue,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: AppColors.black),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.message, color: AppColors.black),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none, color: AppColors.black),
          ),
        ],
        bottom: TabBar(
          controller: tabController,
          labelColor: AppColors.blue,
          unselectedLabelColor: AppColors.gray,
          indicatorColor: AppColors.blue,
          tabs: const [
            Tab(icon: Icon(Icons.home)),
            Tab(icon: Icon(Icons.people)),
            Tab(icon: Icon(Icons.ondemand_video)),
            Tab(icon: Icon(Icons.storefront)),
            Tab(icon: Icon(Icons.notifications)),
          ],
        ),
      ),

      body: TabBarView(
        controller: tabController,
        children: [
          feedScreen(),
          const Center(child: Text('Friends')),
          const Center(child: Text('Videos')),
          const Center(child: Text('Marketplace')),
          const Center(child: Text('Notifications')),
        ],
      ),
    );
  }

  Widget feedScreen() {
    return ListView(
      children: [
        const SizedBox(height: 12),

        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Stories',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),

        const SizedBox(height: 10),

        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: stories.length,
            itemBuilder: (context, index) {
              return StoryCard(story: stories[index]);
            },
          ),
        ),

        const Divider(thickness: 7, color: Color(0xFFF0F2F5)),

        ...posts.map((post) => PostCard(post: post)),
      ],
    );
  }
}
