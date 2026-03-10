class PostEntity {
  final String id;
  final String tag;
  final String image;
  final String question;
  final String user;
  final String city;

  PostEntity({
    required this.id,
    required this.tag,
    required this.image,
    required this.question,
    required this.user,
    required this.city,
  });

  factory PostEntity.fromJson(Map<String, dynamic> json) {
    return PostEntity(
      id: json["id"],
      tag: json["tag"],
      image: json["img"],
      question: json["question"],
      user: json["user"],
      city: json["city"],
    );
  }
}
