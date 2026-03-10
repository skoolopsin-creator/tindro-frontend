import 'dart:ui';
import 'package:flutter/material.dart';

class ChatInputBar extends StatelessWidget {
  final VoidCallback onFocusChat;

  const ChatInputBar({
    super.key,
    required this.onFocusChat,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: Stack(
        alignment: Alignment.center,
        children: [
          /// 🔮 Blurred glass bar
          Positioned(
            bottom: 0,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(40),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Container(
                  width: 300,
                  height: 56,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.85),
                    borderRadius: BorderRadius.circular(40),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: onFocusChat,
                        icon: const Icon(Icons.attach_file,
                            color: Colors.black87),
                      ),
                      IconButton(
                        onPressed: onFocusChat,
                        icon: const Icon(Icons.keyboard,
                            color: Colors.black87),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          /// 🎤 Floating Mic Button
          Positioned(
            top: 0,
            child: GestureDetector(
              onTap: onFocusChat,
              child: Container(
                width: 64,
                height: 64,
                decoration: const BoxDecoration(
                  color: Colors.pink,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black38,
                      blurRadius: 20,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.mic,
                  color: Colors.white,
                  size: 30,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
