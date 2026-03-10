import 'package:flutter/material.dart';

class BoostModal extends StatelessWidget {
  const BoostModal({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        children: [
          const Text("Boost Profile 🚀",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          const Text("Get 10x more profile views in next 30 minutes"),
          const Spacer(),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                minimumSize: const Size(double.infinity, 56)),
            onPressed: () => Navigator.pop(context),
            child: const Text("Activate Boost"),
          )
        ],
      ),
    );
  }
}
