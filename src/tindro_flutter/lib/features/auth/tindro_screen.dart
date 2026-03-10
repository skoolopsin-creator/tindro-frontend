import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TindroScreen extends StatelessWidget {
  const TindroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final avatars = [
      const Offset(.28, .10),
      const Offset(.58, .05),
      const Offset(.80, .14),

      const Offset(.24, .25),
      const Offset(.59, .27),
    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Center(
        child: Container(
          width: 390,
          height: 754,
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                blurRadius: 30,
                color: Colors.black.withOpacity(.2),
              )
            ],
          ),
          child: Stack(
            children: [
              /// Rings
              Positioned(
                top: 120,
                left: 195,
                child: Transform.translate(
                  offset: const Offset(-120, -120),
                  child: SizedBox(
                    width: 240,
                    height: 240,
                    child: Stack(
                      children: [
                        _ring(240, Colors.pink.shade100),
                        _ring(190, Colors.pink.shade200),
                        _ring(140, Colors.pink.shade300),
                      ],
                    ),
                  ),
                ),
              ),

              /// Floating avatars
              ...avatars.asMap().entries.map((e) {
                final i = e.key;
                final pos = e.value;

                return Positioned(
                  left: 390 * pos.dx - 30,
                  top: 754 * pos.dy - 30,
                  child: _avatar(i),
                );
              }),

              /// Center avatar
              Positioned(
                top: 70,
                left: 195 - 48,
                child: _centerAvatar(),
              ),

              /// Text + buttons
              Column(
                children: [
                  const Spacer(flex: 4),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: RichText(
                      textAlign: TextAlign.center,
                      text:  TextSpan(
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                        children: [
                          TextSpan(text: "Let's meeting new\n"),
                          TextSpan(
                            text: "people around you",
                            style: TextStyle(
                              foreground: Paint()
                                ..shader = LinearGradient(
                                  colors: [Colors.purple, Colors.pink],
                                ).createShader(
                                  const Rect.fromLTWH(0, 0, 200, 40),
                                ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Column(
                      children: [
                        _primaryButton(
                          "Login with Phone",
                          Icons.phone,
                          () => context.go("/phone-login"),
                        ),
                        const SizedBox(height: 16),
                        _googleButton(),
                        const SizedBox(height: 16),
                        GestureDetector(
                          onTap: () => context.go("/signup"),
                          child: const Text(
                            "Don't have an account?  Sign Up",
                            style: TextStyle(
                              color: Colors.purple,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),

                  const Spacer(flex: 1),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  static Widget _ring(double size, Color color) {
    return Center(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: color, width: 15),
        ),
      ),
    );
  }

  static Widget _avatar(int i) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 4),
        image: DecorationImage(
          image: NetworkImage(
              "https://randomuser.me/api/portraits/${i.isEven ? "women" : "men"}/${i + 40}.jpg"),
          fit: BoxFit.cover,
        ),
        boxShadow: const [
          BoxShadow(blurRadius: 10, color: Colors.black26),
        ],
      ),
    );
  }

  static Widget _centerAvatar() {
    return Container(
      width: 96,
      height: 96,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 8),
        image: DecorationImage(
             image: AssetImage(
                            "assets/images/68.jpg",
                          ),
          fit: BoxFit.cover,
        ),
        boxShadow: const [
          BoxShadow(blurRadius: 20, color: Colors.black26),
        ],
      ),
    );
  }

  static Widget _primaryButton(
      String text, IconData icon, VoidCallback onTap) {
    return ElevatedButton.icon(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.purple.shade700,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 56),
        shape: const StadiumBorder(),
      ),
      icon: Icon(icon),
      label: Text(text),
    );
  }

  static Widget _googleButton() {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.purple.shade100,
        foregroundColor: Colors.purple.shade700,
        minimumSize: const Size(double.infinity, 56),
        shape: const StadiumBorder(),
      ),
      child: const Text("Login with Google"),
    );
  }
}
