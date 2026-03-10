import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../search_partner/profile_model.dart';
import '../discover/filters_sheet.dart';
import 'provider/recommendation_provider.dart';
import 'package:provider/provider.dart';
class SearchPartnersScreen extends StatefulWidget {
  const SearchPartnersScreen({super.key});

  @override
  State<SearchPartnersScreen> createState() => _SearchPartnersScreenState();
}

class _SearchPartnersScreenState extends State<SearchPartnersScreen> {
  

  @override
void initState() {
  super.initState();
  Future.microtask(() {
    context.read<RecommendationProvider>().load();
  });
}


  void removeTopCard() {
  context.read<RecommendationProvider>().removeTop();
}


  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecommendationProvider>();
final profiles = provider.profiles;
if (provider.loading) {
  return const Scaffold(
    body: Center(child: CircularProgressIndicator()),
  );
}

if (profiles.isEmpty) {
  return const Scaffold(
    body: Center(child: Text("No more profiles")),
  );
}
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      body: SafeArea(
        
        child: Column(
          children: [
            _buildHeader(),
            _buildTabs(),
            const SizedBox(height: 20),

            /// Card Stack
           Expanded(
  child: Stack(
     clipBehavior: Clip.none,
    alignment: Alignment.center,
    children: List.generate(profiles.length, (index) {
       final profile = profiles[index];

      

      return Positioned(
       top: 20.0 * index,          // vertical stacking
        child: Transform.scale(
          scale: 1 - (index * 0.05), // card shrink
          child: SwipeCard(
            key: ValueKey(profile.id),
            profile: profile,
           isTop: index == 0,
            onSwipeLeft: removeTopCard,
            onSwipeRight: removeTopCard,
          ),
        ),
      );
    }).reversed.toList(),   // important: top card always on top
  ),
),

            _buildActions(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
  return Padding(
    padding: const EdgeInsets.all(16),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const CircleAvatar(
          backgroundImage:
              NetworkImage("https://randomuser.me/api/portraits/women/15.jpg"),
        ),
        Row(
          children: [
InkWell(
  onTap: () => context.go('/likes'),
  child: const _CircleIcon(Icons.favorite_border),
),

            const SizedBox(width: 10),

            // 🔥 TUNE BUTTON
            GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (_) => const FiltersSheet(),
                );
              },
              child: const _CircleIcon(Icons.tune),
            ),
          ],
        )
      ],
    ),
  );
}


  Widget _buildTabs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(40),
        ),
        child: Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () => context.go("/home"),
                child: const Padding(
                  padding: EdgeInsets.all(12),
                  child: Center(child: Text("Make Friends")),
                ),
              ),
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: const Center(
                  child: Text("Search Partners",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActions() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _ActionButton(
              icon: Icons.close,
              color: Colors.white,
              onTap: removeTopCard),
          const SizedBox(width: 24),
          _ActionButton(
              icon: Icons.star,
              color: Colors.purple,
              size: 70,
              onTap: removeTopCard),
          const SizedBox(width: 24),
          _ActionButton(
              icon: Icons.favorite,
              color: Colors.pink,
              onTap: removeTopCard),
        ],
      ),
    );
  }
}
class SwipeCard extends StatefulWidget {
  final Profile profile;
  final VoidCallback onSwipeLeft;
  final VoidCallback onSwipeRight;
  final bool isTop;

  const SwipeCard({
    super.key,
    required this.profile,
    required this.onSwipeLeft,
    required this.onSwipeRight,
    required this.isTop,
  });

  @override
  State<SwipeCard> createState() => _SwipeCardState();
}

class _SwipeCardState extends State<SwipeCard> {
  double dx = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * .85,
      height: 460,
      child: Column(
        children: [
          // 🖼️ IMAGE (SWIPEABLE)
      // 🖼️ IMAGE (SWIPEABLE)
Expanded(
  child: GestureDetector(
    onPanUpdate: widget.isTop
        ? (d) => setState(() => dx += d.delta.dx)
        : null,
    onPanEnd: widget.isTop
        ? (_) {
            if (dx > 120) widget.onSwipeRight();
            if (dx < -120) widget.onSwipeLeft();
            setState(() => dx = 0);
          }
        : null,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      transform: Matrix4.translationValues(dx, 0, 0)
        ..rotateZ(dx / 400),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(30),
        ),
        image: DecorationImage(
          image: NetworkImage(widget.profile.image),
          fit: BoxFit.cover,
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 15)
        ],
      ),
      child: _ImageOverlay(profile: widget.profile),
    ),
  ),
),

          // 🧾 FIXED WHITE PANEL (DOES NOT MOVE)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${widget.profile.name}, ${widget.profile.age}",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  widget.profile.location,
                  style: TextStyle(color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ImageOverlay extends StatelessWidget {
  final Profile profile;
  const _ImageOverlay({required this.profile});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 16,
          left: 16,
          child: _GlassPill(text: profile.distance),
        ),
        Positioned(
          top: 16,
          right: 16,
          child: _GlassPill(text: profile.match, isPrimary: true),
        ),
      ],
    );
  }
}

class _CircleIcon extends StatelessWidget {
  final IconData icon;

  const _CircleIcon(this.icon);

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: Colors.white,
      radius: 20,
      child: Icon(
        icon,
        size: 20,
        color: Colors.purple,
      ),
    );
  }
}



class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.color,
    this.size = 60,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(100),
        onTap: onTap,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: const [
              BoxShadow(
                blurRadius: 20,
                color: Colors.black26,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Icon(
            icon,
            size: 32,
            color: color == Colors.white ? Colors.black : Colors.white,
          ),
        ),
      ),
    );
  }
}


class _GlassPill extends StatelessWidget {
  final String text;
  final bool isPrimary;

  const _GlassPill({
    required this.text,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: isPrimary ? Colors.purple : Colors.white.withOpacity(0.25),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
          ),
        ],
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
