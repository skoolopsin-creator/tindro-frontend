import 'package:flutter/material.dart';
import '../domain/entities/notification_entity.dart';
import '../domain/repositories/notifications_repository.dart';

class NotificationsProvider extends ChangeNotifier {
  final NotificationsRepository repo;

  NotificationsProvider(this.repo);

  bool loading = false;
 List<NotificationEntity> _list = [];

  List<NotificationEntity> get list => _list;

  Future<void> load() async {
    loading = true;
    notifyListeners();

    try {
      _list = await repo.getAll();
    } catch (e) {
      debugPrint("Notification load error: $e");
    }
    loading = false;
    notifyListeners();
  }
  Future<void> markAsRead(String id) async {
    await repo.markRead(id);

    final index = _list.indexWhere((n) => n.id == id);
    if (index != -1) {
      _list[index] = NotificationEntity(
        id: _list[index].id,
        type: _list[index].type,
        text: _list[index].text,
        imageUrl: _list[index].imageUrl,
        timeAgo: _list[index].timeAgo,
        isUnread: false,
      );
      notifyListeners();
    }
  }
}
