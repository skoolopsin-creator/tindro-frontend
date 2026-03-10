class InterestEntity {
  final String name;
  final String? category;
  final double? confidenceScore;

  InterestEntity({
    required this.name,
    this.category,
    this.confidenceScore,
  });

  factory InterestEntity.fromJson(Map<String, dynamic> json) {
    return  InterestEntity(
      name: json['interestName'],
      category: json['category'],
      confidenceScore: (json['confidenceScore'] as num?)?.toDouble(),
    );
  }
}
