import '../datasources/notifications_remote_datasource.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../../domain/entities/notification_entity.dart';

class NotificationsRepositoryImpl
    implements NotificationsRepository {
  final NotificationsRemoteDataSource remote;

  NotificationsRepositoryImpl(this.remote);

  @override
  Future<List<NotificationEntity>> getAll() {
    return remote.getAll();
  }
    Future<void> markRead(String id) {
    return remote.markAsRead(id);
  }
}
