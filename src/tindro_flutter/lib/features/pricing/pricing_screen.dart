import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'widgets/arrow_button.dart';
import 'widgets/plan_card.dart';
import 'models/pricing_models.dart';

class PricingScreen extends StatefulWidget {
  const PricingScreen({super.key});

  @override
  State<PricingScreen> createState() => _PricingScreenState();
}

class _PricingScreenState extends State<PricingScreen> {
  int index = 0;

  final PageController _controller = PageController();

  final plans = [
    Plan(
      name: "TINDRO+",
      price: "₹499",
      perMonth: "₹499 / month",
      sixMonthPrice: "₹1,999",
      sixMonthPer: "₹333 / month",
      save: "Save 33%",
      popular: false,
      features: [
        "Unlimited Likes",
        "See Who Likes You",
        "5 Super Likes per week",
        "1 Boost per month",
        "1 Permanent Post per month",
        "1 Permanent Story per week",
        "View other's Story",
      ],
    ),
    Plan(
      name: "TINDRO Gold",
      price: "₹799",
      perMonth: "₹799 / month",
      sixMonthPrice: "₹1,499",
      sixMonthPer: "₹249 / month",
      save: "Save 70%",
      popular: true,
      badge: "MOST POPULAR IN INDIA",
      features: [
        "Everything in TINDRO+",
        "1 Permanent Post per week",
        "Unlimited Daily Stories",
        "See who viewed your Story",
        "4 Boosts per month",
        "Gold Crown Badge",
      ],
    ),
  ];

  void next() {
    if (index < plans.length - 1) {
      index++;
      _controller.animateToPage(
        index,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOut,
      );
      setState(() {});
    }
  }

  void prev() {
    if (index > 0) {
      index--;
      _controller.animateToPage(
        index,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOut,
      );
      setState(() {});
    }
  }

@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: const Color(0xFFFFF1F1),
    body: SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            /// Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => context.pop(),
                  ),
                ],
              ),
            ),


            /// Intro
            const Text("🔥", style: TextStyle(fontSize: 28)),
            const SizedBox(height: 4),
            const Text(
              "India ka Apna Dating App",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            const Text(
              "Match karo • Story lagao • Post karo",
              style: TextStyle(color: Colors.black54, fontSize: 16),
            ),

            const SizedBox(height: 12),

            /// 👇 FIX: Give PageView a FIXED HEIGHT
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.82,
              child: Stack(
                children: [
                  PageView.builder(
                    controller: _controller,
                    itemCount: plans.length,
                    onPageChanged: (i) => setState(() => index = i),
                    itemBuilder: (context, i) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: PlanCard(plan: plans[i]),
                      );
                    },
                  ),

                  if (index > 0)
                    Positioned(
                      left: 0,
                      top: 220,
                      child: ArrowButton(
                        icon: Icons.chevron_left,
                        onTap: prev,
                      ),
                    ),

                  if (index < plans.length - 1)
                    Positioned(
                      right: 0,
                      top: 220,
                      child: ArrowButton(
                        icon: Icons.chevron_right,
                        onTap: next,
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            /// Dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                plans.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.all(4),
                  height: 8,
                  width: index == i ? 36 : 8,
                  decoration: BoxDecoration(
                    color: index == i ? Colors.red : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 6),

            /// Footer
            Padding(
              padding: const EdgeInsets.all(12),
              child: RichText(
                text: const TextSpan(
                  style: TextStyle(color: Colors.black54),
                  children: [
                    TextSpan(text: "First 5000 users get "),
                    TextSpan(
                      text: "Gold for Life at ₹999",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

}
