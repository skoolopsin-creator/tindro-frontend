class Profile {
  final String id;          // backend Guid → String
  final String name;
  final int age;
  final String location;
  final String distance;
  final String match;
  final String image;

  Profile({
    required this.id,
    required this.name,
    required this.age,
    required this.location,
    required this.distance,
    required this.match,
    required this.image,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      id: json["id"].toString(),
      name: json["name"] ?? "",
      age: json["age"] ?? 0,
      location: json["location"] ?? "",
      distance: json["distance"] ?? "",
      match: "${json["matchPercentage"] ?? 0}%",
      image: json["photoUrl"] ??
          "https://via.placeholder.com/300",
    );
  }
}
