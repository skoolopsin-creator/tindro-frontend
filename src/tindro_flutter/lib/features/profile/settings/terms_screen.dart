import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text("Terms of Service"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _Section("Acceptance of Terms", "By using Tindro you agree..."),
          _Section("Eligibility", "You must be at least 18..."),
          _Section("User Conduct", "No abuse, harassment..."),
          _Section("Privacy", "Your data is protected..."),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final String text;
  const _Section(this.title, this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(text, style: const TextStyle(color: Colors.grey)),
      ]),
    );
  }
}
