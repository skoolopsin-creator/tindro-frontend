import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  int step = 1;
  final int totalSteps = 5;

  String gender = "";
  String interestedIn = "";
  String name = "";
  DateTime? birthday;
  List<String?> photos = List.filled(6, null);

  void next() {
    if (step < totalSteps) setState(() => step++);
  }

  void back() {
    if (step > 1) setState(() => step--);
  }

  double get progress => step / totalSteps;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8f9fc),
      body: Center(
        child: Container(
          width: 390,
          height: 754,
          color: Colors.white,
          child: Column(
            children: [
              _progressBar(),
              Expanded(child: _stepContent()),
              _navButtons()
            ],
          ),
        ),
      ),
    );
  }

  Widget _progressBar() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Step $step of $totalSteps"),
              GestureDetector(
                onTap: () => context.go("/tindro"),
                child: const Text("Exit"),
              )
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: Colors.grey.shade200,
              valueColor: const AlwaysStoppedAnimation(
                Color(0xff8b5cf6),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _stepContent() {
    switch (step) {
      case 1:
        return _genderStep();
      case 2:
        return _interestStep();
      case 3:
        return _infoStep();
      case 4:
        return _photoStep();
      case 5:
        return _doneStep();
      default:
        return const SizedBox();
    }
  }

  Widget _genderStep() {
    return _centered(
      "My gender is",
      "You can change this later",
      [
        _option("Woman", "woman"),
        _option("Man", "man"),
        _option("More options", "more"),
      ],
    );
  }

  Widget _interestStep() {
    return _centered(
      "I am interested in",
      "Select all that apply",
      ["Women", "Men", "Everyone"]
          .map((e) => _option(e, e))
          .toList(),
    );
  }

  Widget _infoStep() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const Text("Tell us about you", style: TextStyle(fontSize: 30)),
          const SizedBox(height: 30),
          TextField(
            decoration: const InputDecoration(hintText: "Your name"),
            onChanged: (v) => name = v,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            child: Text(birthday == null
                ? "Select Birthday"
                : birthday.toString().split(" ").first),
            onPressed: () async {
              birthday = await showDatePicker(
                context: context,
                firstDate: DateTime(1960),
                lastDate: DateTime.now(),
                initialDate: DateTime(2000),
              );
              setState(() {});
            },
          )
        ],
      ),
    );
  }

  Widget _photoStep() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Text("Add your best photos", style: TextStyle(fontSize: 28)),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            itemCount: 6,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
            itemBuilder: (c, i) {
              return Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.camera_alt),
              );
            },
          )
        ],
      ),
    );
  }

  Widget _doneStep() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("You're all set!", style: TextStyle(fontSize: 32)),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => context.go("/home"),
            child: const Text("Start Swiping"),
          )
        ],
      ),
    );
  }

  Widget _navButtons() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          if (step > 1)
            TextButton(onPressed: back, child: const Text("Back")),
          const Spacer(),
          if (step < totalSteps)
            ElevatedButton(
              onPressed: _canProceed() ? next : null,
              child: const Text("Continue"),
            )
        ],
      ),
    );
  }

  bool _canProceed() {
    if (step == 1) return gender.isNotEmpty;
    if (step == 2) return interestedIn.isNotEmpty;
    if (step == 3) return name.isNotEmpty && birthday != null;
    return true;
  }

  Widget _option(String label, String value) {
    final selected =
        (step == 1 ? gender : interestedIn) == value;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            if (step == 1) gender = value;
            if (step == 2) interestedIn = value;
          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: selected ? Colors.purple : Colors.grey.shade200,
          minimumSize: const Size(double.infinity, 60),
        ),
        child: Text(label,
            style: TextStyle(color: selected ? Colors.white : Colors.black)),
      ),
    );
  }

  Widget _centered(String title, String subtitle, List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Text(title, style: const TextStyle(fontSize: 30)),
          const SizedBox(height: 8),
          Text(subtitle),
          const SizedBox(height: 30),
          ...children
        ],
      ),
    );
  }
}
