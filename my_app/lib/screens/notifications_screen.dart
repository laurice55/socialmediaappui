import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
      ),
      body: ListView(
        children: const [
          NotificationItem(
            username: "Maria",
            action: "liked your post",
            time: "2 min ago",
          ),
          NotificationItem(
            username: "John",
            action: "commented: Nice pic!",
            time: "10 min ago",
          ),
          NotificationItem(
            username: "Alex",
            action: "started following you",
            time: "1 hour ago",
          ),
        ],
      ),
    );
  }
}

// 🔔 Notification UI Widget
class NotificationItem extends StatelessWidget {
  final String username;
  final String action;
  final String time;

  const NotificationItem({
    super.key,
    required this.username,
    required this.action,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundImage: NetworkImage("https://i.pravatar.cc/150"),
      ),
      title: RichText(
        text: TextSpan(
          style: const TextStyle(color: Colors.black),
          children: [
            TextSpan(
              text: username,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: " $action"),
          ],
        ),
      ),
      subtitle: Text(time),
      trailing: const Icon(Icons.favorite, color: Colors.red),
    );
  }
}