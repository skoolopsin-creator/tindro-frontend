import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MatchBanner extends StatelessWidget {
  final String matchName;
  final String myAvatar;
  final String matchAvatar;
  final VoidCallback onSendMessage;

  const MatchBanner({
    super.key,
    required this.matchName,
    required this.myAvatar,
    required this.matchAvatar,
    required this.onSendMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 40),
        const Text("It's a Match!",
            style: TextStyle(
                fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
        const SizedBox(height: 10),
         Text("You connected with $matchName",
            style: TextStyle(color: Colors.white70)),

        const SizedBox(height: 30),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children:  [
            CircleAvatar(radius: 40,
                backgroundImage: NetworkImage(myAvatar)),
            SizedBox(width: 16),
            CircleAvatar(radius: 55,
                backgroundImage: NetworkImage(matchAvatar)),
          ],
        ),

        const SizedBox(height: 30),

        ElevatedButton(
          onPressed: onSendMessage,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.purple,
            shape: const StadiumBorder(),
          ),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: Text("Send a Message"),
          ),
        ),

        TextButton(
          onPressed: () => context.push("/matches"),
          child: const Text("Keep Swiping",
              style: TextStyle(color: Colors.white70)),
        )
      ],
    );
  }
}
