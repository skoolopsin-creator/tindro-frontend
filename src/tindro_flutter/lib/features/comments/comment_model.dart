class Comment {
  final String user;
  final String message;
  final String time;
  final String avatar;
  bool liked;

  Comment({
    required this.user,
    required this.message,
    required this.time,
    required this.avatar,
    this.liked = false,
  });
}
