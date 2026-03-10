class ProfileEntity {
  final String id;
  final String name;
  final int age;
  final String city;
  final String bio;
 final String? photoUrl; 
 final List<String> photos;
  final List<String> interests;


  ProfileEntity({
    required this.id,
    required this.name,
    required this.age,
    required this.city,
    required this.bio,
    this.photoUrl,  
    required this.photos,
    required this.interests,
  });

  factory ProfileEntity.fromJson(Map<String, dynamic> json) {
    return ProfileEntity(
      id: json["id"],
      name: json["name"] ?? "",
      age: json["age"] ?? 0,
      city: json["city"] ?? "",
      bio: json["bio"] ?? "",
      photoUrl: json["photoUrl"], 
      photos: List<String>.from(json['photos'] ?? []),
      interests: List<String>.from(json['interests'] ?? []),
    );
  }
}
