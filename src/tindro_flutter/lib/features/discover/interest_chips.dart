import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../discover/provider/interest_provider.dart';

class InterestChips extends StatelessWidget {
  const InterestChips({super.key});

  @override
  Widget build(BuildContext context) {
     final provider = context.watch<InterestProvider>();

    if (provider.loading) {
      return const CircularProgressIndicator();
    }
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: provider.interests.map((i) {
        return Chip(
          label: Text(i.name),
          avatar: const Icon(Icons.local_fire_department,
              size: 16, color: Colors.pink),
          backgroundColor: Colors.white,
          shape: StadiumBorder(side: BorderSide(color: Colors.pink.shade100)),
        );
      }).toList(),
    );
  }
}
