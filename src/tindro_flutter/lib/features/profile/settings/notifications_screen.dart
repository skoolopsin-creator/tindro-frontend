import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'widgets/toggle_item.dart';
import 'package:provider/provider.dart';
import '../provider/notifications_settings_provider.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool push = true;
  bool matches = true;
  bool messages = true;
  bool updates = false;

  @override
  Widget build(BuildContext context) {
      final provider = context.watch<NotificationsSettingsProvider>();
       if (provider.loading) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text("Notifications"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
            ToggleItem(
          title: "Enable Notifications",
          value: provider.push,
         onChanged: (v) => provider.togglePush(v),
        ),
          ToggleItem(title: "Matches", value: provider.matches, onChanged: (v) => provider.toggleMatches(v)),
          ToggleItem(title: "Messages", value: provider.messages, onChanged: (v) => provider.toggleMessages(v)),
          ToggleItem(title: "App Updates", value: provider.updates, onChanged: (v) => provider.toggleUpdates(v)),
          const SizedBox(height: 30),
        
          const SizedBox(height: 30),

        ],
      ),
    );
  }
}
