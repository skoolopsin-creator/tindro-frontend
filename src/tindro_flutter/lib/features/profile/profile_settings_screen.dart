import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'provider/profile_provider.dart';


class ProfileSettingsScreen extends StatelessWidget {
  const ProfileSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileProvider>();
final profile = provider.profile;

    return Scaffold(
      backgroundColor: Colors.white,
     body: SafeArea(
  child: SingleChildScrollView(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
              /// Back Button
              Align(
                alignment: Alignment.centerLeft,
                child: InkWell(
                  onTap: () => context.push('/profile'),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.chevron_left),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              /// Profile
            if (profile != null)
  Column(
    children: [
      CircleAvatar(
        radius: 56,
        backgroundImage: profile.photoUrl != null
            ? NetworkImage(profile.photoUrl!)
            : const AssetImage("assets/images/avatar_placeholder.png")
                as ImageProvider,
      ),
      const SizedBox(height: 12),
      Text(
        "${profile.name}, ${profile.age}",
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 4),
      Text(
        profile.city.toUpperCase(),
        style: const TextStyle(
            color: Colors.grey, fontWeight: FontWeight.w600),
      ),
    ],
  )
else
  const Center(child: CircularProgressIndicator()),

              const SizedBox(height: 20),

              /// Visibility Toggle

              const SizedBox(height: 20),

              /// Profile Completion
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.pink.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text("70%", style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        "Complete your\nprofile to stand out",
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple.shade900,
                        foregroundColor: Colors.white,
                        shape: const StadiumBorder(),
                      ),
                      onPressed: () => context.push('/profile-settings/edit-profile'),
                      child: const Text("Edit Profile"),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// Menu Cards
              _MenuCard(
                title: "Language",
                subtitle: "English",
                icon: Icons.language,
                onTap: () => context.go('/language'),
              ),
              const SizedBox(height: 12),
              _MenuCard(
                title: "Setting",
                icon: Icons.settings,
                onTap: () => context.push('/profile-settings/settings'),
              ),

const SizedBox(height: 32),

              /// Premium Box
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(color: Colors.black12, blurRadius: 10),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.pink.shade300,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text("★", style: TextStyle(color: Colors.white, fontSize: 22)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text("Get more matches",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    const SizedBox(height: 4),
                    const Text("Be seen by more people in Encounters",
                        style: TextStyle(color: Colors.grey)),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: () => context.push('/pricing'),
                      child: const Text(
                        "Upgrade to Premium",
                        style: TextStyle(
                          color: Colors.pink,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
     ),
    );

  }
}



class _MenuCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _MenuCard({
    required this.title,
    required this.icon,
    required this.onTap,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 8),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.pink),
            const SizedBox(width: 12),
            Expanded(
              child: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
            if (subtitle != null)
              Text(subtitle!, style: const TextStyle(color: Colors.grey)),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
