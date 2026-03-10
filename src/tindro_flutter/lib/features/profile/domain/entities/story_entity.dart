class StoryEntity {
  final String id;
  final String image;

  StoryEntity({
    required this.id,
    required this.image,
  });

  factory StoryEntity.fromJson(Map<String, dynamic> json) {
    return StoryEntity(
      id: json["id"],
      image: json["image"],
    );
  }
}
