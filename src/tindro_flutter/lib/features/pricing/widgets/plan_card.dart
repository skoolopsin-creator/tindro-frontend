import 'package:flutter/material.dart';

import '../models/pricing_models.dart';
class PlanCard extends StatelessWidget {
  final Plan plan;

  const PlanCard({super.key, required this.plan});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            boxShadow: const [
              BoxShadow(color: Colors.black12, blurRadius: 16),
            ],
            border: plan.popular
                ? Border.all(color: Colors.amber, width: 4)
                : null,
            color: Colors.white,
          ),
          
          child: Column(
            children: [
              /// Header
             /// Header
Container(
  padding: const EdgeInsets.all(24),
  decoration: BoxDecoration(
    borderRadius: const BorderRadius.vertical(
      top: Radius.circular(28),
    ),
    gradient: LinearGradient(
      colors: plan.popular
          ? [Colors.amber, Colors.orange, Colors.red]
          : [Colors.red, Colors.pink],
    ),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    
    children: [
      Row(
         mainAxisAlignment: MainAxisAlignment.center,
  crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Icon(
            plan.popular
                ? Icons.workspace_premium
                : Icons.auto_awesome,
            color: Colors.white,
            size: 28,
          ),
          const SizedBox(width: 6),
          Text(
            plan.name,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
        ],
      ),
      const SizedBox(height: 10),
  Row(
  mainAxisAlignment: MainAxisAlignment.center,
  crossAxisAlignment: CrossAxisAlignment.end,
  children: [
    Text(
      plan.price,
      style: const TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w900,
        color: Colors.white,
      ),
    ),
    const SizedBox(width: 6),
    Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        "/ month",
        style: TextStyle(
          fontSize: 16,
          color: Colors.white.withOpacity(0.75),
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
  ],
),


    
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.25),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Text(
              plan.sixMonthPrice,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              "${plan.sixMonthPer} • ${plan.save}",
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
    ],
  ),
),

              /// Features
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    ...plan.features.map(
                      (f) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            const Icon(Icons.check_circle,
                                color: Colors.green),
                            const SizedBox(width: 10),
                            Expanded(
                                child: Text(f,
                                    style: const TextStyle(fontSize: 16))),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: const StadiumBorder(),
                        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32,),
                        backgroundColor:
                            plan.popular ? Colors.red : Colors.white,
                        foregroundColor:
                            plan.popular ? Colors.white : Colors.red,
                        side: plan.popular
                            ? null
                            : const BorderSide(color: Colors.red),
                      ),
                      onPressed: () {},
                      child: Text(
                        plan.popular ? "Get 70% OFF Now" : "Choose Plan",
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),

        /// Badge
        if (plan.popular && plan.badge != null)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                      colors: [Colors.amber, Colors.orange]),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  plan.badge!,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 10),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
