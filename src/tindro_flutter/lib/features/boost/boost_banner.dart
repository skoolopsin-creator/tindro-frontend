import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'boost_provider.dart';

class BoostBanner extends StatelessWidget {
  const BoostBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final boost = context.watch<BoostProvider>();

    if (!boost.isBoosting) return const SizedBox();

    final mins = boost.timeLeft ~/ 60;
    final secs = boost.timeLeft % 60;

    return Text(
      "$mins:${secs.toString().padLeft(2, '0')}",
      style: const TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.bold,
        color: Colors.purple,
      ),
    );
  }
}
