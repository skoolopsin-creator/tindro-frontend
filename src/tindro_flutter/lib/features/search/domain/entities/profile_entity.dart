class ProfileEntity {
  final String id;
  final String name;
  final int age;
  final String city;
  final String imageUrl;
  final double distance;

  ProfileEntity({
    required this.id,
    required this.name,
    required this.age,
    required this.city,
    required this.imageUrl,
    required this.distance,
  });

  factory ProfileEntity.fromJson(Map<String, dynamic> json) {
    return ProfileEntity(
      id: json["id"],
      name: json["name"],
      age: json["age"],
      city: json["city"],
      imageUrl: json["photoUrl"],
      distance: json["distanceKm"].toDouble(),
    );
  }
}
