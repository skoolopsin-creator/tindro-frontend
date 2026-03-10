import '../../../../core/network/api_client.dart';

class PrivacyRemoteDataSource {
  final ApiClient api;

  PrivacyRemoteDataSource(this.api);

  Future<Map<String, dynamic>?> getPrivacy() async {
    final res = await api.get(
      "/api/ProfileSettings/Privacy",
    );
    return res;
  }

  Future<void> updatePrivacy({
    required bool isProfilePublic,
    required bool showDistance,
    required bool onlineStatus,
    required bool readReceipts,
    required bool messagesAllowed,
    required bool ghostMode,
  }) async {
    await api.post(
      "/api/ProfileSettings/Privacy",
      data: {
        "isProfilePublic": isProfilePublic,
        "showDistance": showDistance,
        "onlineStatus": onlineStatus,
        "readReceipts": readReceipts,
        "messagesAllowed": messagesAllowed,
        "ghostMode": ghostMode,
      },
    );
  }

  Future<void> updateDiscoveryPrivacy({
    required bool isLocationEnabled,
    required bool hideDistance,
    required bool isPaused,
    required bool verifiedOnlyMap,
  }) async {
    await api.post(
      "/api/v1/discovery/privacy-settings",
      data: {
        "isLocationEnabled": isLocationEnabled,
        "hideDistance": hideDistance,
        "isPaused": isPaused,
        "verifiedOnlyMap": verifiedOnlyMap,
      },
    );
  }

  Future<void> updateDiscoverySettings({
  required double distanceKm,
  required bool onlyInRange,
}) async {
  await api.post(
    "/api/v1/discovery/privacy-settings",
    data: {
      "maxDistanceKm": distanceKm,
      "onlyInRange": onlyInRange,
    },
  );
}

}
