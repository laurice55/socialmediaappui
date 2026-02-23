import 'dart:async';
import 'package:flutter/material.dart';
import '../models/post.dart';
import '../widgets/post_card.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';
import 'search_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  final List<Post> _posts = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _fetchPosts();
  }

  Future<void> _fetchPosts() async {
    await Future.delayed(const Duration(seconds: 2)); // simulate API call

    // Example dummy posts:
    _posts.addAll([
      Post(
        username: 'Adele',
        handle: '@Adele',
        avatarUrl: 'https://i.pravatar.cc/150?img=12',
        content: 'Check out this amazing photo from my last trip!',
        date: DateTime.now().subtract(const Duration(minutes: 10)),
        type: PostType.image,
        mediaUrl:
        'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?auto=format&fit=crop&w=600&q=80',
        likes: 2000,
        comments: 150,
        shares: 30,
      ),
      Post(
        username: 'Samuel Smith',
        handle: '@iphone.lover',
        avatarUrl: 'https://i.pravatar.cc/150?img=14',
        content: 'Here is a cool video I took yesterday!',
        date: DateTime.now().subtract(const Duration(minutes: 45)),
        type: PostType.video,
        mediaUrl:
        'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
        likes: 530,
        comments: 45,
        shares: 15,
      ),
      Post(
        username: 'Jack',
        handle: '@funny.gal',
        avatarUrl: 'https://i.pravatar.cc/150?img=20',
        content: 'Just feeling great today!',
        date: DateTime.now().subtract(const Duration(hours: 1, minutes: 5)),
        type: PostType.text,
        likes: 120,
        comments: 30,
        shares: 10,
      ),
    ]);

    setState(() {
      _loading = false;
    });
  }

  Widget _buildFeed() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return RefreshIndicator(
      onRefresh: () async {
        setState(() {
          _loading = true;
        });
        _posts.clear();
        await _fetchPosts();
      },
      child: ListView(
        children: [
          // 🔵 HEADER
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    alignment: Alignment.centerLeft,
                    child: const Text("What's on your mind?"),
                  ),
                ),
              ],
            ),
          ),

          const Divider(),

          // 🧩 POSTS
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _posts.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              return PostCard(post: _posts[index]);
            },
          ),
        ],
      ),
    );
  }

  void _onTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Build pages dynamically so feed updates when _loading changes
    final List<Widget> pages = [
      _buildFeed(),
      const SearchScreen(),
      const NotificationsScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey[600],
        onTap: _onTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Feed'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
              icon: Icon(Icons.notifications), label: 'Notifications'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}