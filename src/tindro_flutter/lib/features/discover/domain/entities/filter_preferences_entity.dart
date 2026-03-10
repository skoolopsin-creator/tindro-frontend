class FilterPreferencesEntity {
  final double distanceKm;
  final int maxAge;
  final bool makeFriends;
  final bool dating;
  final bool onlineOnly;

  FilterPreferencesEntity({
    required this.distanceKm,
    required this.maxAge,
    required this.makeFriends,
    required this.dating,
    required this.onlineOnly,
  });

  Map<String, dynamic> toJson() {
    return {
      "distanceKm": distanceKm,
      "maxAge": maxAge,
      "makeFriends": makeFriends,
      "dating": dating,
      "onlineOnly": onlineOnly,
    };
  }
}
