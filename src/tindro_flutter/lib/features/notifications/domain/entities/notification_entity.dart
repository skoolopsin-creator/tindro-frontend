class NotificationEntity {
  final String id;
  final String type; // like, match, message, story, post, comment
  final String text;
  final String imageUrl;
  final String timeAgo;
  final bool isUnread;

  NotificationEntity({
    required this.id,
    required this.type,
    required this.text,
    required this.imageUrl,
    required this.timeAgo,
    required this.isUnread,
  });

  factory NotificationEntity.fromJson(Map<String, dynamic> json) {
    return NotificationEntity(
      id: json['id'],
      type: json['type'],
      text: json['text'],
      imageUrl: json['imageUrl'],
      timeAgo: json['timeAgo'],
      isUnread: json['isUnread'] ?? false,
    );
  }
}
