import 'dart:async';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:tindro/features/auth/provider/auth_provider.dart';  
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _scale;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _scale = Tween(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _opacity = Tween(begin: 0.0, end: 1.0).animate(_controller);

    _controller.forward();

    // Redirect after 2 seconds
     WidgetsBinding.instance.addPostFrameCallback((_) {
    _bootstrap();
  });

  }
Future<void> _bootstrap() async {
  final auth = context.read<AuthProvider>();

  // 🔐 Restore token from secure storage
  await auth.restoreSession();

  // Optional: keep splash visible for UX
  await Future.delayed(const Duration(seconds: 2));

  if (!mounted) return;

 
}

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            "assets/images/splash.png",
            fit: BoxFit.cover,
          ),

          Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (_, child) {
                return Opacity(
                  opacity: _opacity.value,
                  child: Transform.scale(
                    scale: _scale.value,
                    child: child,
                  ),
                );
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text(
                    "India ka Apna Dating App",
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 6),
                  Icon(Icons.favorite, color: Colors.red, size: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
