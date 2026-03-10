class PostEntity {
  final String id;
  final String image;
  final String description;
  final List<String> tags;

  PostEntity({
    required this.id,
    required this.image,
    required this.description,
    required this.tags,
  });

  factory PostEntity.fromJson(Map<String, dynamic> json) {
    return PostEntity(
      id: json["id"],
      image: json["image"],
      description: json["description"],
      tags: List<String>.from(json["tags"]),
    );
  }
}
