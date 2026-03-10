class LikeUserEntity {
  final String userId;
  final String name;
  final int age;
  final String city;
  final String photo;

  LikeUserEntity({
    required this.userId,
    required this.name,
    required this.age,
    required this.city,
    required this.photo,
  });

  factory LikeUserEntity.fromJson(Map<String, dynamic> json) {
    return LikeUserEntity(
      userId: json["userId"],
      name: json["name"],
      age: json["age"],
      city: json["city"],
      photo: json["photo"],
    );
  }
}
