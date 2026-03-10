import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'boost_provider.dart';

class BoostModal extends StatelessWidget {
  const BoostModal({super.key});

  @override
  Widget build(BuildContext context) {
    final boost = context.read<BoostProvider>();

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Boost Your Profile 🚀",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text(
              "Get 5x more visibility for 30 minutes",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text("🔥 Appear on top\n⚡ More views\n❤️ Faster likes"),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                shape: const StadiumBorder(),
              ),
              onPressed: () {
                boost.startBoost(30);
                Navigator.pop(context);
              },
              child: const Text("Activate Boost"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            )
          ],
        ),
      ),
    );
  }
}
