import 'package:flutter/material.dart';
import '../data/datasources/notifications_settings_remote_datasource.dart';
class NotificationsSettingsProvider extends ChangeNotifier {
  final NotificationsSettingsRemoteDataSource remote;

  NotificationsSettingsProvider(this.remote);

  bool push = false;
  bool matches = false;
  bool messages = false;
  bool updates = false;

  bool loading = false;

  Future<void> load() async {
    loading = true;
    notifyListeners();

    final res = await remote.getSettings();

    if (res != null) {
      push = res["pushEnabled"] ?? false;
      matches = res["matchNotifications"] ?? false;
      messages = res["messageNotifications"] ?? false;
      updates = res["updateNotifications"] ?? false;
    }

    loading = false;
    notifyListeners();
  }

  // 🔥 ADD THESE METHODS

  Future<void> togglePush(bool value) async {
    push = value;
    notifyListeners();
    await save();
  }

  Future<void> toggleMatches(bool value) async {
    matches = value;
    notifyListeners();
    await save();
  }

  Future<void> toggleMessages(bool value) async {
    messages = value;
    notifyListeners();
    await save();
  }

  Future<void> toggleUpdates(bool value) async {
    updates = value;
    notifyListeners();
    await save();
  }

  Future<void> save() async {
    await remote.updateSettings(
      push: push,
      matches: matches,
      messages: messages,
      updates: updates,
    );
  }
}
