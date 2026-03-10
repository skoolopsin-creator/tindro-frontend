import '../../../../core/network/api_client.dart';

class NotificationsSettingsRemoteDataSource {
  final ApiClient api;

  NotificationsSettingsRemoteDataSource(this.api);

  Future<Map<String, dynamic>?> getSettings() async {
    return await api.get("/api/profile-settings/notifications");
  }

  Future<void> updateSettings({
    required bool push,
    required bool matches,
    required bool messages,
    required bool updates,
  }) async {
    await api.post(
      "/api/profile-settings/notifications",
      data: {
        "pushEnabled": push,
        "matchNotifications": matches,
        "messageNotifications": messages,
        "updateNotifications": updates,
      },
    );
  }
}
