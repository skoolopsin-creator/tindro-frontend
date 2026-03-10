import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppShell extends StatelessWidget {
  final Widget child;
  const AppShell({required this.child, super.key});

  int _currentIndex(String location) {
    if (location.startsWith("/home")) return 0;
    if (location.startsWith("/discover")) return 1;
    if (location.startsWith("/matches")) return 2;
    if (location.startsWith("/chat")) return 3;
    if (location.startsWith("/profile")) return 4;
    return 0;
  }

  bool _hideBottom(String location) {
    return location.contains("/messages") || location.startsWith("/chat/");
  }

  @override
  Widget build(BuildContext context) {
   final location = GoRouterState.of(context).uri.toString();

    final index = _currentIndex(location);

    return Scaffold(
      body: child,
      bottomNavigationBar: _hideBottom(location)
          ? null
          : BottomNavigationBar(
              currentIndex: index,
              onTap: (i) {
                switch (i) {
                  case 0:
                    context.go("/home");
                    break;
                  case 1:
                    context.go("/discover");
                    break;
                  case 2:
                    context.go("/matches");
                    break;
                  case 3:
                    context.go("/chat");
                    break;
                  case 4:
                    context.go("/profile");
                    break;
                }
              },
              selectedItemColor: Colors.purple,
              unselectedItemColor: Colors.grey,
              items: const [
                BottomNavigationBarItem(
                    icon: Icon(Icons.home), label: "Home"),
                BottomNavigationBarItem(
                    icon: Icon(Icons.explore), label: "Discover"),
                BottomNavigationBarItem(
                    icon: Icon(Icons.favorite), label: "Matches"),
                BottomNavigationBarItem(
                    icon: Icon(Icons.chat), label: "Chat"),
                BottomNavigationBarItem(
                    icon: Icon(Icons.person), label: "Profile"),
              ],
            ),
    );
  }
}
