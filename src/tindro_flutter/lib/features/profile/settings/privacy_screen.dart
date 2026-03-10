import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'widgets/toggle_item.dart';
import 'widgets/menu_item.dart';
import 'package:provider/provider.dart';
import '../provider/privacy_provider.dart';

class PrivacyScreen extends StatefulWidget {
  const PrivacyScreen({super.key});

  @override
  State<PrivacyScreen> createState() => _PrivacyScreenState();
}

class _PrivacyScreenState extends State<PrivacyScreen> {
  bool profile = true;
  bool online = true;
  bool receipts = false;
  bool messages = true;
  bool ghost = false; 
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PrivacyProvider>(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text("Privacy"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
            ToggleItem(
                title: "Profile Visibility",
                value: provider.profilePublic,
                onChanged: (v) async {
                  provider.profilePublic = v;
                  provider.notifyListeners();
                  await provider.saveProfileSettings();
                },
              ),
          ToggleItem(title: "Online Status", value: provider.onlineStatus, onChanged: (v) async { 
            provider.onlineStatus = v;
            provider.notifyListeners();
            await provider.saveProfileSettings();
          }),
          
          ToggleItem(title: "Ghost Mode", value: provider.ghostMode, onChanged: (v) async {
            provider.ghostMode = v;
            provider.notifyListeners();
            await provider.saveProfileSettings();
          }),
          ToggleItem(title: "Read Receipts", value: provider.readReceipts, onChanged: (v) async {
            provider.readReceipts = v;
            provider.notifyListeners();
            await provider.saveProfileSettings();
          }), 
          ToggleItem(title: "Allow Messages", value: provider.messagesAllowed, onChanged: (v) async {
            provider.messagesAllowed = v;
            provider.notifyListeners();
            await provider.saveProfileSettings();
          }),
           
           ToggleItem(
                title: "Pause Account",
                value: provider.isPaused,
                onChanged: (v) async {
                  provider.isPaused = v;
                  provider.notifyListeners();
                  await provider.saveDiscoveryPrivacySettings();
                },
              ),
          const SizedBox(height: 30),
          const Center(
            child: Text("Legal", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
          ),
          MenuItem(title: "Privacy Policy", route: "/profile-settings/settings/terms"),
          MenuItem(title: "Data & Permissions", route: "/profile-settings/settings/terms"),
          MenuItem(title: "Blocked Accounts", route: "/profile-settings/settings/terms"),
          
          const SizedBox(height: 30),
          const Center(
            child: Text("Delete Account", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          )
        ],
      ),
    );
  }
}
