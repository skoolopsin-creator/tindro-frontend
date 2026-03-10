import 'package:flutter/material.dart';

class InterestChip extends StatelessWidget {
  final String label;
  final bool active;

  const InterestChip(this.label, {this.active = true, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: active ? Colors.white : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: active ? Colors.grey.shade200 : Colors.grey.shade300,
        ),
        boxShadow: [
          if (active)
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 2),
            )
        ],
      ),
      child: Text(
        label,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: active ? Colors.black87 : Colors.grey,
        ),
      ),
    );
  }
}
