import 'package:flutter/material.dart';

import '../../../../core/network/api_client.dart';
import '../../search_partner/profile_model.dart';
import '../data/swipe_remote_datasource.dart';
class RecommendationProvider extends ChangeNotifier {
  final ApiClient api;
  final SwipeRemoteDataSource swipeRemote;

  RecommendationProvider(this.api)
      : swipeRemote = SwipeRemoteDataSource(api);

  List<Profile> profiles = [];
  bool loading = false;
  int page = 1;

  // -----------------------------
  // LOAD RECOMMENDATIONS
  // -----------------------------
  Future<void> load() async {
    loading = true;
    notifyListeners();

    final res = await api.get(
      "/api/v1/recommendations/discover?page=$page&pageSize=20",
    );

    profiles = (res["recommendations"] as List)
        .map((e) => Profile.fromJson(e))
        .toList();

    loading = false;
    notifyListeners();
  }

  // -----------------------------
  // SWIPE RIGHT (LIKE)
  // -----------------------------
  Future<bool> swipeRight(Profile profile) async {
    final matched = await swipeRemote.swipe(
      targetUserId: profile.id,
      isLike: true,
    );

    removeTop();
    return matched;
  }

  // -----------------------------
  // SWIPE LEFT (DISLIKE)
  // -----------------------------
  Future<void> swipeLeft(Profile profile) async {
    await swipeRemote.swipe(
      targetUserId: profile.id,
      isLike: false,
    );

    removeTop();
  }

  // -----------------------------
  // REMOVE CARD
  // -----------------------------
  void removeTop() {
    if (profiles.isNotEmpty) {
      profiles.removeAt(0);
      notifyListeners();
    }
  }
}
