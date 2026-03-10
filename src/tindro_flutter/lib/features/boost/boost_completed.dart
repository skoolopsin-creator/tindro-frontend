import 'package:flutter/material.dart';

class BoostCompleted extends StatelessWidget {
  const BoostCompleted({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: const Text("Boost Completed 🎉"),
      content: const Text("You reached 4x more users during boost!"),
      actions: [
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Awesome"),
        )
      ],
    );
  }
}
