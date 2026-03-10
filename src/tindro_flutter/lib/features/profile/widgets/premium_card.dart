import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

void _inviteFriends() {
  Share.share(
    "🔥 Join me on Tindro — India’s new dating app!\n"
    "Find matches, post stories & connect nearby.\n\n"
    "👉 https://tindro.app/invite",
  );
}

class PremiumCard extends StatelessWidget {
  final VoidCallback onTap;

  const PremiumCard({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24), // ✅ KEY FIX
      child: Column(
        children: [
          /// Super Likes
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              minimumSize: const Size(double.infinity, 56),
              shape: const StadiumBorder(),
            ),
            onPressed: onTap,
            icon: const Icon(Icons.flash_on, color: Colors.white),
            label: const Text(
              "Get Super Likes",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          const SizedBox(height: 12),

          /// Share + Media
          Row(
            children: [
              /// Share Profile
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 56),
                    shape: const StadiumBorder(),
                  ),
                 onPressed: _inviteFriends,
                  icon: const Icon(Icons.person_add, color: Colors.pink),
                  label: const Text("Invite Friends"),
                ),
              ),

              const SizedBox(width: 12),

              /// View Media
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 56),
                    shape: const StadiumBorder(),
                  ),
                  onPressed: () {
                    context.push('/media-picker');
                  },
                  icon: const Icon(Icons.photo_library),
                  label: const Text("View Media"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
