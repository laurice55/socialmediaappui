import 'package:flutter/material.dart';

class ActionButtonRow extends StatefulWidget {
  const ActionButtonRow({super.key});

  @override
  State<ActionButtonRow> createState() => _ActionButtonRowState();
}

class _ActionButtonRowState extends State<ActionButtonRow> {
  bool isLiked = false;
  int likeCount = 0;

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likeCount += isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // ❤️ LIKE BUTTON
          GestureDetector(
            onTap: toggleLike,
            child: Row(
              children: [
                Icon(
                  isLiked ? Icons.favorite : Icons.favorite_border,
                  color: isLiked ? Colors.red : Colors.black,
                ),
                const SizedBox(width: 5),
                Text("$likeCount"),
              ],
            ),
          ),

          // 💬 COMMENT BUTTON
          GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Comment clicked")),
              );
            },
            child: const Row(
              children: [
                Icon(Icons.comment),
                SizedBox(width: 5),
                Text("Comment"),
              ],
            ),
          ),

          // 🔁 SHARE BUTTON
          GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Shared!")),
              );
            },
            child: const Row(
              children: [
                Icon(Icons.share),
                SizedBox(width: 5),
                Text("Share"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}