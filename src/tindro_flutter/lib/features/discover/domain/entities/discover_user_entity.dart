class DiscoverUserEntity {
  final String id;
  final String name;
  final int age;
  final String city;
  final String photo;
  final String distance;

  DiscoverUserEntity({
    required this.id,
    required this.name,
    required this.age,
    required this.city,
    required this.photo,
    required this.distance,
  });

  factory DiscoverUserEntity.fromJson(Map<String, dynamic> json) {
    return DiscoverUserEntity(
      id: json["id"],
      name: json["name"],
      age: json["age"],
      city: json["city"],
      photo: json["photo"],
      distance: json["distance"],
    );
  }
}
