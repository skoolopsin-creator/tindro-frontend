import 'package:flutter/material.dart';

class VisibilityCard extends StatefulWidget {
  @override
  State<VisibilityCard> createState() => _VisibilityCardState();
}

class _VisibilityCardState extends State<VisibilityCard> {
  bool visible = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.grey.shade100,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Profile Visibility",
              style: TextStyle(fontWeight: FontWeight.bold)),
          Switch(
            activeColor: Colors.pink,
            value: visible,
            onChanged: (v) => setState(() => visible = v),
          )
        ],
      ),
    );
  }
}
