import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'provider/matches_provider.dart';
class MatchProfileScreen  extends StatefulWidget {
   final String userId;

  const MatchProfileScreen({super.key,required this.userId});

  @override
  State<MatchProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<MatchProfileScreen> {
  int index = 0;

  
@override
void initState() {
  super.initState();
   context.read<MatchesProvider>().loadProfile(widget.userId);
}

  @override
  Widget build(BuildContext context) {

    final provider = context.watch<MatchesProvider>();

if (provider.loading) {
  return const Scaffold(
    body: Center(child: CircularProgressIndicator()),
  );
}

final profile = provider.selectedProfile;

if (profile == null) {
  return const Scaffold(
    body: Center(child: Text("Profile not found")),
  );
}

    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            onPageChanged: (i) => setState(() => index = i),
            itemCount: profile.photos.length,
            itemBuilder: (_, i) => Image.network(profile.photos[i], fit: BoxFit.cover),
          ),

          /// Top Bar
          Positioned(
            top: 40,
            left: 16,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),

          /// Bottom Card
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("${profile.name}, ${profile.age}",
                      style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(profile.city, style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 20),

                  /// Action Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _circle(Icons.close, Colors.grey),
                      _circle(Icons.star, Colors.purple),
                      _circle(Icons.favorite, Colors.pink),
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _circle(IconData icon, Color color) {
    return CircleAvatar(
      radius: 28,
      backgroundColor: color,
      child: Icon(icon, color: Colors.white),
    );
  }
}
