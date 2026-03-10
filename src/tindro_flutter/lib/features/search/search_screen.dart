import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../discover/filters_sheet.dart';
import 'provider/search_provider.dart';
import 'package:provider/provider.dart';
import 'domain/entities/profile_entity.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  
  @override
void initState() {
  super.initState();
  Future.microtask(() {
    context.read<SearchProvider>().load(null);
  });
}

   void showFilters() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const FiltersSheet(),
    );
  }
  final categories = [
    "Long-term Partner",
    "Serious Date",
    "Free Tonight",
    "New friends",
  ];

  
  

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SearchProvider>();

if (provider.loading) {
  return const Center(child: CircularProgressIndicator());
}

final profiles = provider.profiles;
if (profiles.isEmpty) {
  return const Center(child: Text("No users found"));
}

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              /// 🔍 Search Bar
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.search, color: Colors.grey),
                          const SizedBox(width: 8),
                           Expanded(
                            child: TextField(
                                              onChanged: (v) {
                                                context.read<SearchProvider>().load(v);
                                              },
                                              decoration: const InputDecoration(
                                                hintText: "Search interests, places, vibes",
                                                border: InputBorder.none,
                                              ),
                                            )

                          ),
                          GestureDetector(
                            onTap: () => context.go('/discover'),
                            child: const Icon(Icons.close,
                                color: Colors.grey),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: showFilters,
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                          )
                        ],
                      ),
                      child: const Icon(Icons.tune),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              /// 🔥 Category Sections
              ...categories.map(
                (title) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Text("🔥", style: TextStyle(fontSize: 18)),
                            const SizedBox(width: 4),
                            Text(
                              title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        const Text(
                          "View all",
                          style: TextStyle(
                            color: Colors.pink,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    /// Profile Horizontal List
                    SizedBox(
                      height: 190,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: profiles.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          final p = profiles[index];
                          return _ProfileCard(profile: p);
                        },
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),

              /// Filter Bottom Sheet (placeholder)
           
            ],
          ),
        ),
      ),
    );
  }
}


class _ProfileCard extends StatelessWidget {
    final ProfileEntity profile;

   const _ProfileCard({required this.profile});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            Image.network(
              profile.imageUrl,
              width: 130,
              height: 190,
              fit: BoxFit.cover,
            ),

            /// Gradient Overlay
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withOpacity(0.85),
                    Colors.black.withOpacity(0.2),
                    Colors.transparent,
                  ],
                ),
              ),
            ),

            /// Distance
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.85),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "${profile.distance} km",
                  style: const TextStyle(fontSize: 10),
                ),
              ),
            ),

            /// Name & City
            Positioned(
              bottom: 24,
              left: 8,
              right: 8,
              child: Text(
                  "${profile.name}, ${profile.age}",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Positioned(
              bottom: 8,
              left: 8,
              child: Text(
                profile.city,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 10,
                  letterSpacing: 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class _FilterOverlay extends StatelessWidget {
  final VoidCallback onClose;

  const _FilterOverlay({required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.pink.shade50,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "Filters (Coming Soon)",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: onClose,
          ),
        ],
      ),
    );
  }
}
