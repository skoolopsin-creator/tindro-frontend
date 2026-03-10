import 'package:flutter/material.dart';
import '../data/datasources/privacy_remote_datasource.dart';

class PrivacyProvider extends ChangeNotifier {
  final PrivacyRemoteDataSource remote;

  PrivacyProvider(this.remote);

  bool loading = false;

  bool profilePublic = true;
  bool showDistance = true;
  bool onlineStatus = true;
  bool readReceipts = false;
  bool messagesAllowed = true;
  bool ghostMode = false;
  bool isPaused = false;
  bool verifiedOnly = false;
double distance = 100;
bool onlyInRange = false;

  Future<void> load() async {
    loading = true;
    notifyListeners();

    final res = await remote.getPrivacy();

    if (res != null) {
      profilePublic = res["isProfilePublic"] ?? true;
      showDistance = res["showDistance"] ?? true;
      onlineStatus = res["onlineStatus"] ?? true;
      readReceipts = res["readReceipts"] ?? false;
      messagesAllowed = res["messagesAllowed"] ?? true;
      ghostMode = res["ghostMode"] ?? false;
      isPaused = res["isPaused"] ?? false;
    }

    loading = false;
    notifyListeners();
  }

  Future<void> saveProfileSettings() async {
    await remote.updatePrivacy(
      isProfilePublic: profilePublic,
      showDistance: showDistance,     
      ghostMode: ghostMode,
      readReceipts: readReceipts,
      messagesAllowed: messagesAllowed,
      onlineStatus: onlineStatus,
    );
  }

  Future<void> saveDiscoveryPrivacySettings() async {
    await remote.updateDiscoveryPrivacy(
      isLocationEnabled: true,
      hideDistance: !showDistance,
      isPaused: isPaused,
      verifiedOnlyMap: verifiedOnly,

    );
  }
  Future<void> saveDiscoverySettings() async {
  await remote.updateDiscoverySettings(
    distanceKm: distance,
    onlyInRange: onlyInRange,
  );
}

}
