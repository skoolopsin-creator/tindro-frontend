class StoryEntity {
  final String id;
  final String userName;
  final String imageUrl;
  final DateTime createdAt;

  StoryEntity({
    required this.id,
    required this.userName,
    required this.imageUrl,
    required this.createdAt,
  });

  factory StoryEntity.fromJson(Map<String, dynamic> json) {
    return StoryEntity(
      id: json["id"],
      userName: json["userName"],
      imageUrl: json["imageUrl"],
      createdAt: DateTime.parse(json["createdAt"]),
    );
  }
}
