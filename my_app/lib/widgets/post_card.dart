import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/post.dart';
import 'video_player_widget.dart';

class PostCard extends StatefulWidget {
  final Post post;
  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  @override
  Widget build(BuildContext context) {
    final post = widget.post;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Avatar
          CircleAvatar(
            radius: 24,
            backgroundImage: CachedNetworkImageProvider(post.avatarUrl),
          ),
          const SizedBox(width: 12),

          /// Post content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Username and handle
                Row(
                  children: [
                    Text(
                      post.username,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      post.handle,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 6),

                /// Text content
                Text(post.content),

                const SizedBox(height: 8),

                /// Media
                if (post.type == PostType.image && post.mediaUrl != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CachedNetworkImage(
                      imageUrl: post.mediaUrl!,
                      fit: BoxFit.cover,
                      height: 200,
                      width: double.infinity,
                    ),
                  ),

                if (post.type == PostType.video && post.mediaUrl != null)
                  VideoPlayerWidget(videoUrl: post.mediaUrl!),

                const SizedBox(height: 8),

                /// Actions row (likes, comments, shares)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _IconWithCount(icon: Icons.comment, count: post.comments),
                    _IconWithCount(icon: Icons.repeat, count: post.shares),
                    _IconWithCount(icon: Icons.favorite_border, count: post.likes),
                    const Icon(Icons.share, color: Colors.grey),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _IconWithCount extends StatelessWidget {
  final IconData icon;
  final int count;
  const _IconWithCount({required this.icon, required this.count});

  @override
  Widget build(BuildContext context) {
    String formatCount(int n) {
      if (n >= 1000000) return "${(n / 1000000).toStringAsFixed(1)}M";
      if (n >= 1000) return "${(n / 1000).toStringAsFixed(1)}K";
      return n.toString();
    }

    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        const SizedBox(width: 4),
        Text(formatCount(count), style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}