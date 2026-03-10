import '../../../../core/network/api_client.dart';

class SwipeRemoteDataSource {
  final ApiClient api;
  SwipeRemoteDataSource(this.api);

  Future<bool> swipe({
    required String targetUserId,
    required bool isLike,
  }) async {
    final res = await api.post(
      "/api/match/swipe",
      data: {
        "targetUserId": targetUserId,
        "isLike": isLike,
      },
   
    );

    if (res == null) return false;

    return res["matched"] == true;
  }
}
