import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../discover/filters_sheet.dart';
import '../boost/boost_banner.dart';
import '../boost/boost_modal.dart';
import 'match_card.dart';
import 'match_profile_screen.dart';
import 'provider/matches_provider.dart';
import 'package:provider/provider.dart';
class MatchesScreen extends StatefulWidget {
  const MatchesScreen({super.key});

  @override
  State<MatchesScreen> createState() => _MatchesScreenState();
}

class _MatchesScreenState extends State<MatchesScreen> {
  bool _loaded = false;

 @override
void initState() {
  super.initState();
  Future.microtask(() {
    if (!_loaded) {
      context.read<MatchesProvider>().loadMatches();
      _loaded = true;
    }
  });
}


  

void openFilters(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const FiltersSheet(),
    );
  }
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MatchesProvider>();

if (provider.loading) {
  return const Scaffold(
    body: Center(child: CircularProgressIndicator()),
  );
}


final matches = provider.matches;
if (matches.isEmpty) {
  return const Scaffold(
    body: Center(child: Text("No matches found")),
  );
}

    return Scaffold(
        appBar: AppBar(
          title: const Text("Matches"),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(),
          ),
          actions: [
            IconButton(
                        onPressed: () => openFilters(context),
                        icon: const Icon(Icons.tune)),
          ],
        ),
        body: Column(
          children: [
            const SizedBox(height: 16),

            /// 🔥 TOP ICONS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _CircleIcon(
                  icon: Icons.favorite,
                  label: "Likes 32",
                  color: Colors.pink,
                  onTap: () => context.push('/likes'),
                ),
                _CircleIcon(
                  icon: Icons.handshake,
                  label: "Connect 15",
                  color: Colors.purple,
                  onTap: () {},
                ),
                 _BoostButton(),
              ],
            ),

            const SizedBox(height: 20),

             Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                   "Your Matches • ${matches.length}",

                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// 🧩 MATCH GRID
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: matches.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemBuilder: (context, index) {
                  final m = matches[index];

                  return MatchCard(
                     name: m.name,
                    age: m.age,
                    city: m.city,
                   distance: "${m.distanceKm.toStringAsFixed(1)} km",
                    matchPercent: "${(m.matchScore * 100).toInt()}%",
                     image: m.photoUrl,
                    onTap: () {
                  context.push("/u/${m.id}");

                       
                      
                    },
                  );
                },
              ),
            ),
          ],
        ),
      
    );
  }
}



class _BoostButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () => showDialog(
            context: context,
            builder: (_) => const BoostModal(),
          ),
          child: Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Colors.purple.shade100,
              shape: BoxShape.circle,
              boxShadow: const [
                BoxShadow(color: Colors.black12, blurRadius: 6),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.auto_awesome, color: Colors.purple),
                BoostBanner(),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Text("Boost 30",
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.purple)),
      ],
    );
  }
}


class _CircleIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _CircleIcon({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              shape: BoxShape.circle,
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                ),
              ],
            ),
            child: Icon(
              icon,
              color: color,
              size: 28,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }
}
