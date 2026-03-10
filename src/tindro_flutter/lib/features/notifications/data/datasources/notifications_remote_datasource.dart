import '../../../../core/network/api_client.dart';
import '../../domain/entities/notification_entity.dart';

class NotificationsRemoteDataSource {
  final ApiClient api;
  NotificationsRemoteDataSource(this.api);

  Future<List<NotificationEntity>> getAll() async {
    final res = await api.get("/api/notifications");
    return (res as List)
        .map((e) => NotificationEntity.fromJson(e))
        .toList();
  }
   Future<void> markAsRead(String id) async {
    await api.post("/api/v1/notifications/$id/read");
  }
}
