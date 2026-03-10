import 'package:flutter/material.dart';
import 'widgets/photo_slider.dart';
import 'widgets/profile_stats.dart';
import 'widgets/interest_chip.dart';
import 'widgets/premium_card.dart';
import 'package:go_router/go_router.dart';
import '../feeds/sheets/create_content_sheet.dart';
import 'package:tindro/shared/security/secure_screen.dart';
import 'package:provider/provider.dart';
import 'provider/profile_provider.dart';


class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isBlurred = false; // optional, for blur effect

@override
void initState() {
  super.initState();

  SecureScreen.enable(onScreenshot: _handleScreenshot);

  Future.microtask(() {
    context.read<ProfileProvider>().loadProfile();
  });
}

  @override
  void dispose() {
    // Disable secure screen
    SecureScreen.disable();
    super.dispose();
  }

  void _handleScreenshot() {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Screenshots are not allowed 🚫')),
    );

    setState(() => _isBlurred = true);
  
  }

  void _openCreateSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => const CreateContentSheet(),
    );
  }



  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileProvider>();

if (provider.loading) {
  return const Scaffold(
    body: Center(child: CircularProgressIndicator()),
  );
}


final profile = provider.profile;

if (profile == null) {
  return const Scaffold(
    body: Center(child: Text("No profile found")),
  );
}


    return Scaffold(
      backgroundColor: const Color(0xFFFDF1F7),
       floatingActionButton: FloatingActionButton(
    backgroundColor: Colors.pink,
    onPressed: () => _openCreateSheet(context),
    child: const Icon(Icons.add, color: Colors.white),
  ),
      body: SafeArea(
          child: Stack(
    children: [
         SingleChildScrollView(
          child: Column(
            children: [
              /// Header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Profile",
                        style: TextStyle(
                            fontSize: 28, fontWeight: FontWeight.bold)),
                    IconButton(
                      icon: const Icon(Icons.settings),
                      onPressed: () {
context.push("/profile-settings");

                      },
                    )
                    
                  ],
                ),
              ),


              /// Photo Slider
PhotoSlider(images: profile.photos),

              /// Name + City
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children:  [
                     Text(
                        "${profile.name}, ${profile.age}",
                        style: const TextStyle(
                            fontSize: 32, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        profile.city,
                        style: const TextStyle(color: Colors.grey),
                      ),
                  ],
                ),
              ),

              /// About
               Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  profile.bio,
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 20),

              /// Interests
              Wrap(
                spacing: 10,
                children: profile.interests
      .map((i) => InterestChip(i))
      .toList(),
              ),

              const SizedBox(height: 20),

              /// Stats
              const ProfileStats(),

              const SizedBox(height: 20),

              /// Premium Buttons
                PremiumCard(
                  onTap: () {
                    Navigator.pushNamed(context, "/pricing");
                  },
                ),

              const SizedBox(height: 30),
               if (_isBlurred)
                Positioned.fill(
                  child: Container(
                    color: Colors.black.withOpacity(0.6),
                  ),
                ),
            ],
          ),
    
  ),
    ]
     ),
    ),
    );
  }
}
