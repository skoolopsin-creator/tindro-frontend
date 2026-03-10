import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int index = 0;

  final slides = const [
    {
      "title": "Connect & Start Talking",
      "text": "Find someone who matches your vibe and start chatting instantly.",
      "image": "assets/images/onboard1.png"
    },
    {
      "title": "Build Real Bonds",
      "text": "Turn chats into meaningful connections. Stay engaged, express yourself.",
      "image": "assets/images/onboard2.png"
    },
    {
      "title": "Make It Special",
      "text": "Take your connection beyond the screen. Every story deserves a chance.",
      "image": "assets/images/onboard3.png"
    }
  ];

  void next() {
    if (index < slides.length - 1) {
      setState(() => index++);
    } else {
      context.go("/tindro");
    }
  }

  void skip() {
    context.go("/tindro");
  }

  @override
  Widget build(BuildContext context) {
    final slide = slides[index];

    return Scaffold(
      body: Center(
        child: Container(
          width: 390,
          height: 744,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            color: Colors.white.withOpacity(0.1),
          ),
          child: Stack(
            children: [
              Column(
                children: [
                  const SizedBox(height: 50),

                  /// Image
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    child: Image.asset(
                      slide["image"]!,
                      key: ValueKey(slide["image"]),
                      height: 280,
                    ),
                  ),

                  const SizedBox(height: 40),

                  /// Title
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [Colors.orange, Colors.pink],
                    ).createShader(bounds),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: Text(
                        slide["title"]!,
                        key: ValueKey(slide["title"]),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  /// Text
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Padding(
                      key: ValueKey(slide["text"]),
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                      child: Text(
                        slide["text"]!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.black87),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// Dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      slides.length,
                      (i) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: i == index ? 28 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: Colors.purple.withOpacity(i == index ? 1 : 0.5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              /// Bottom buttons
              Positioned(
                bottom: 30,
                left: 20,
                right: 20,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: skip,
                      child: const Text("Skip",
                          style: TextStyle(color: Colors.pink)),
                    ),
                    ElevatedButton(
                      onPressed: next,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.pink,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(index == slides.length - 1
                          ? "Get Started"
                          : "Next"),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
