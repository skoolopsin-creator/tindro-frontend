import 'package:flutter/material.dart';
import 'interest_chips.dart';
import '../discover/filters_sheet.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'provider/discover_provider.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final topProfiles = [
    {
      "name": "Halima, 19",
      "distance": "16 km away",
      "city": "BERLIN",
      "img": "https://randomuser.me/api/portraits/women/44.jpg"
    },
    {
      "name": "Vanessa, 18",
      "distance": "4.8 km away",
      "city": "MUNICH",
      "img": "https://randomuser.me/api/portraits/women/65.jpg"
    },
    {
      "name": "James, 20",
      "distance": "2.2 km away",
      "city": "HANOVER",
      "img": "https://randomuser.me/api/portraits/men/32.jpg"
    },
  ];

@override
void initState() {
  super.initState();
  Future.microtask(() {
    context.read<DiscoverProvider>().loadDiscover();
  });
}

  void openFilters() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const FiltersSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DiscoverProvider>();

if (provider.loading) {
  return const Center(child: CircularProgressIndicator());
}

final topProfiles = provider.users;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            /// Header
            Row(
              children: const [
                Icon(Icons.location_on, color: Colors.pink, size: 18),
                SizedBox(width: 6),
                Text("Germany", style: TextStyle(fontWeight: FontWeight.bold))
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Discover",
                    style:
                        TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                Row(
                  children: [
                    IconButton(
                        onPressed: () => context.go('/search'),

                        icon: const Icon(Icons.search)),
                    IconButton(
                        onPressed: openFilters,
                        icon: const Icon(Icons.tune)),
                  ],
                )
              ],
            ),

            const SizedBox(height: 20),

            /// Top Profiles
            SizedBox(
              height: 260,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: topProfiles.length,
                itemBuilder: (c, i) {
                  final p = topProfiles[i];
                  return Container(
                    width: 180,
                    margin: const EdgeInsets.only(right: 16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: NetworkImage(p.photo),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: const LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [Colors.black87, Colors.transparent],
                        ),
                      ),
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p.distance,
                              style: const TextStyle(
                                  color: Colors.white70)),
                          Text("${p.name}, ${p.age}",
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                          Text(p.city,
                              style: const TextStyle(
                                  color: Colors.white70, fontSize: 12)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 30),

            /// Interests
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Interest",
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Text("View all",
                    style: TextStyle(color: Colors.pink)),
              ],
            ),
            const SizedBox(height: 12),
            const InterestChips(),

            const SizedBox(height: 30),

            /// Around Me Map
            const Text("Around me",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Text("People with “Music” interest around you",
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 12),
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.asset("assets/images/map-sample.PNG",
                      height: 220, width: double.infinity, fit: BoxFit.cover),
                ),
                Positioned(
                  bottom: 16,
                  left: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CircleAvatar(
                        radius: 32,
                        backgroundImage: NetworkImage(
                            "https://randomuser.me/api/portraits/women/44.jpg"),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                            color: Colors.pink,
                            borderRadius: BorderRadius.circular(20)),
                        child: const Text("Connect with Clara 💌",
                            style: TextStyle(color: Colors.white)),
                      )
                    ],
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
