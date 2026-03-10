class MatchEntity {
  final String userId;
  final String name;
  final int avatar;

  MatchEntity({
    required this.userId,
    required this.name,
    required this.avatar,
  });

  factory MatchEntity.fromJson(Map<String, dynamic> json) {
    return MatchEntity(
      userId: json["userId"],
      name: json["name"],
      avatar: json["avatar"],
    );
  }
}
