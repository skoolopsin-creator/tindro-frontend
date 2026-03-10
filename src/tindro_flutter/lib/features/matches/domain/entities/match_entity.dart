class MatchEntity {
  final String id;
  final String name;
  final int age;
  final String city;
  final String photoUrl;
  final double distanceKm;
  final double matchScore;
  final List<String> photos;
  
  MatchEntity({
    required this.id,
    required this.name,
    required this.age,
    required this.city,
    required this.photoUrl,
    required this.distanceKm,
    required this.matchScore,
    required this.photos,
  });

  factory MatchEntity.fromJson(Map<String, dynamic> json) {
    return MatchEntity(
      id: json["id"],
      name: json["name"],
      age: json["age"],
      city: json["city"],
      photoUrl: json["photoUrl"],
      distanceKm: json["distanceKm"].toDouble(),
      matchScore: json["matchScore"].toDouble(),
      photos: List<String>.from(json['photos'] ?? []),
    );
  }
}
