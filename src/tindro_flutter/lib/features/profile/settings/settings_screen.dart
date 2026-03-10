import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'widgets/menu_item.dart';

import 'package:provider/provider.dart';
import '../../auth/provider/auth_provider.dart';
import '../provider/privacy_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  double distance = 100;
  bool onlyInRange = false;

  @override
  Widget build(BuildContext context) {
      final privacy = context.watch<PrivacyProvider>();
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text("Setting"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text("Discovery Settings",
              style: TextStyle(color: Colors.grey)),

          _cardRow("Location", "Hamburg, Germany"),

          _distanceCard(privacy),


          const SizedBox(height: 20),
          const Text("Privacy", style: TextStyle(color: Colors.grey)),

//MenuItem(title: "Change Password", route: "/profile-settings/settings/change-password"),
MenuItem(title: "Notifications", route: "/profile-settings/settings/notificationsettings"),
MenuItem(title: "Privacy Policy", route: "/profile-settings/settings/privacy"),
MenuItem(title: "Terms of Service", route: "/profile-settings/settings/terms"),

          const SizedBox(height: 30),
         Center(
  child: GestureDetector(
    onTap: () async {
  final confirm = await showDialog<bool>(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text("Logout"),
      content: const Text("Are you sure you want to logout?"),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text("Cancel"),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text("Logout", style: TextStyle(color: Colors.red)),
        ),
      ],
    ),
  );

  if (confirm == true) {
    await context.read<AuthProvider>().logout();
    if (!context.mounted) return;
    context.go("/phone-login");
  }
},

    child: const Text(
      "Log out",
      style: TextStyle(
        color: Colors.red,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),
  const SizedBox(height: 8),
          const Center(
              child: Text("© 2025 Tindro version 1.0",
                  style: TextStyle(color: Colors.grey))),
        ],
      ),
    );
  }

  Widget _cardRow(String title, String value) {
    return Card(
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
          Text(value, style: const TextStyle(color: Colors.grey)),
          const Icon(Icons.chevron_right)
        ]),
      ),
    );
  }

Widget _distanceCard(PrivacyProvider privacy) {
  return Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Distance Preference",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text("${privacy.distance.round()} km",
                  style: const TextStyle(color: Colors.pink)),
            ],
          ),

          Slider(
            value: privacy.distance,
            min: 1,
            max: 200,
            onChanged: (v) {
              privacy.distance = v;
              privacy.notifyListeners();
            },
            onChangeEnd: (v) async {
              await privacy.saveDiscoverySettings();
            },
          ),

          SwitchListTile(
            value: privacy.onlyInRange,
            onChanged: (v) async {
              privacy.onlyInRange = v;
              privacy.notifyListeners();
              await privacy.saveDiscoverySettings();
            },
            title: const Text("Only show people in this range"),
          )
        ],
      ),
    ),
  );
}
}
