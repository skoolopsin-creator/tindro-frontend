class CommentEntity {
  final String id;
  final String user;
  final String message;
  final String avatar;
  final String time;
  bool liked;

  CommentEntity({
    required this.id,
    required this.user,
    required this.message,
    required this.avatar,
    required this.time,
    this.liked = false,
  });

  factory CommentEntity.fromJson(Map<String, dynamic> json) {
    return CommentEntity(
      id: json["id"],
      user: json["user"],
      message: json["message"],
      avatar: json["avatar"],
      time: json["time"],
      liked: json["liked"] ?? false,
    );
  }
}
