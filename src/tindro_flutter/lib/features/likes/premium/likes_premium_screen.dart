import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../provider/likes_provider.dart';

class LikesPremiumScreen extends StatefulWidget {
  const LikesPremiumScreen({super.key});

  @override
  State<LikesPremiumScreen> createState() => _LikesPremiumScreenState();
}

class _LikesPremiumScreenState extends State<LikesPremiumScreen> {
  int count = 0;
  @override
  @override
void initState() {
  super.initState();
  Future.microtask(() {
    context.read<LikesProvider>().loadPremiumLikes();
  });
}


  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LikesProvider>();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple, Colors.pink, Colors.redAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              /// Header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Text("Likes",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold)),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => context.pop(),
                    )
                  ],
                ),
              ),

              /// Premium Badge
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.workspace_premium,
                        color: Colors.amber),
                    SizedBox(width: 8),
                    Text("Premium Active",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold)),
                    SizedBox(width: 6),
                    Icon(Icons.check_circle, color: Colors.green),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// Stats
              Text(
                "$count",
                style: const TextStyle(
                    fontSize: 52,
                    fontWeight: FontWeight.w900,
                    color: Colors.white),
              ),
              const Text("Total Likes",
                  style: TextStyle(color: Colors.white70)),

              const SizedBox(height: 20),

              /// LIST
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(32)),
                  ),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: provider.likes.length,

                    itemBuilder: (_, i) {
                        final u = provider.likes[i];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.network(
                                 u.photo,
                                width: 64,
                                height: 64,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${u.name}, ${u.age}",
                                    style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    u.city,
                                    style:
                                        const TextStyle(color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                            CircleAvatar(
                              backgroundColor: Colors.pink,
                              child: const Icon(Icons.favorite,
                                  color: Colors.white),
                            )
                          ],
                        ),
                      );
                    },
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
