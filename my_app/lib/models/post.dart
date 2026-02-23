enum PostType { text, image, video }

class Post {
  final String username;
  final String handle;
  final String avatarUrl;
  final String content;
  final DateTime date;
  final PostType type;
  final String? mediaUrl;
  final int likes;
  final int comments;
  final int shares;

  Post({
    required this.username,
    required this.handle,
    required this.avatarUrl,
    required this.content,
    required this.date,
    required this.type,
    this.mediaUrl,
    required this.likes,
    required this.comments,
    required this.shares,
  });
}