import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'provider/filter_provider.dart';
import 'domain/entities/filter_preferences_entity.dart';

class FiltersSheet extends StatefulWidget {
  const FiltersSheet({super.key});

  @override
  State<FiltersSheet> createState() => _FiltersSheetState();
}

class _FiltersSheetState extends State<FiltersSheet> {
  double distance = 10;
  double age = 25;
  bool friends = false;
  bool dating = false;
  bool online = false;

  void resetFilters() {
    setState(() {
      distance = 10;
      age = 25;
      friends = false;
      dating = false;
      online = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pop(context), // tap outside closes
      child: Container(
        color: Colors.black.withOpacity(0.4),
        child: GestureDetector(
          onTap: () {}, // prevent close when tapping sheet
          child: DraggableScrollableSheet(
            initialChildSize: 0.75,
            minChildSize: 0.5,
            maxChildSize: 0.9,
            builder: (_, controller) {
              return Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                ),
                child: SingleChildScrollView(
                  controller: controller,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Drag handle
                      Center(
                        child: Container(
                          width: 60,
                          height: 5,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),
                      const Center(
                        child: Text(
                          "Filters",
                          style: TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                      ),

                      const SizedBox(height: 24),

                      /// Location
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text("Location",
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w600)),
                          Row(
                            children: [
                              Text("People nearby",
                                  style: TextStyle(color: Colors.grey)),
                              Icon(Icons.chevron_right),
                            ],
                          )
                        ],
                      ),

                      const Divider(height: 32),

                      /// Preferences
                      const Text(
                        "Preferences",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w600),
                      ),

                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Checkbox(
                            value: friends,
                            onChanged: (v) =>
                                setState(() => friends = v!),
                          ),
                          const Text("Make Friends"),
                          const SizedBox(width: 24),
                          Checkbox(
                            value: dating,
                            onChanged: (v) =>
                                setState(() => dating = v!),
                          ),
                          const Text("Dating"),
                        ],
                      ),

                      const Divider(height: 32),

                      /// Distance
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Distance",
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600)),
                          Text(
                            "${distance.toInt()} km",
                            style: const TextStyle(
                                color: Colors.pink,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),

                      Slider(
                        min: 1,
                        max: 200,
                        value: distance,
                        activeColor: Colors.pink,
                        onChanged: (v) =>
                            setState(() => distance = v),
                      ),

                      const Divider(height: 32),

                      /// Age
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Age",
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600)),
                          Text(
                            "20 – ${age.toInt()}",
                            style: const TextStyle(
                                color: Colors.pink,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),

                      Slider(
                        min: 18,
                        max: 60,
                        value: age,
                        activeColor: Colors.pink,
                        onChanged: (v) => setState(() => age = v),
                      ),

                      const Divider(height: 32),

                      /// Online Toggle
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Online now",
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600)),
                          Switch(
                            value: online,
                            activeColor: Colors.pink,
                            onChanged: (v) =>
                                setState(() => online = v),
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),

                      /// Buttons
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.grey.shade200,
                                foregroundColor: Colors.grey,
                                shape: const StadiumBorder(),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                              ),
                              onPressed: resetFilters,
                              child: const Text("Reset"),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.purple.shade900,
                                foregroundColor: Colors.white,
                                shape: const StadiumBorder(),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                              ),
                              onPressed: () async {
  final prefs = FilterPreferencesEntity(
    distanceKm: distance,
    maxAge: age.toInt(),
    makeFriends: friends,
    dating: dating,
    onlineOnly: online,
  );

  await context.read<FilterProvider>().apply(prefs);

  Navigator.pop(context);
},

                              child: const Text("Apply"),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
